# opera-cloud-cli

Generated Go CLIs + MCP servers for **Oracle Hospitality OHIP / OPERA Cloud**, produced via [Printing Press](https://printingpress.dev/).

This is TH1 client-work tooling — wrappers around Oracle's Hospitality REST APIs for use in AI automations against client hotels running OPERA Cloud. Not used by Villa Saint Maxime (Cloudbeds).

## Layout

| Path | What |
|---|---|
| `vendor/hospitality-api-docs/` | Pinned submodule of [oracle/hospitality-api-docs](https://github.com/oracle/hospitality-api-docs). Source of all specs. |
| `.openapi3/` | **Generated**, gitignored. Swagger 2.0 specs from `vendor/` converted to OpenAPI 3 via `scripts/convert-specs.sh`. printing-press hangs on Swagger 2 — see "Swagger 2 → OpenAPI 3" below. |
| `scripts/convert-specs.sh` | Runs `npx swagger2openapi` over every Oracle spec. Idempotent (skips up-to-date targets). |
| `scripts/generate-all.sh` | Single source of truth for the 5 `printing-press generate` invocations. Reads from `.openapi3/`. |
| `Makefile` | `convert-specs`, `regen-*`, `regen-merge-*`, `scorecard-*`, `mcp-audit` targets. |
| `cli/opera-property-ops/` | Generated CLI — runtime ops (reservations, front office, cashiering, housekeeping, profiles, blocks, events, rate plans, ...). 27 specs merged. |
| `cli/opera-property-config/` | Generated CLI — admin/config surface (config endpoints + LOV). 14 specs merged. |
| `cli/opera-distribution/` | Generated CLI — Distribution APIs (channels, content, reservation book/notif, shop). 8 specs merged. |
| `cli/opera-nor1/` | Generated CLI — Nor1 published upsell offers. 1 spec. |
| `cli/opera-oauth/` | Generated CLI — OAuth + token exchange helper. 2 specs. |

Why this split: see `~/.claude/plans/https-printingpress-dev-https-github-com-giggly-storm.md`. tl;dr — merging all 53 specs into one binary causes resource-name collisions; one binary per spec is unwieldy. The 5-CLI split groups by functional cohort (ops vs config) and matches Oracle's own auth boundaries.

## Pinned spec source

Submodule `vendor/hospitality-api-docs` is pinned at:

- **commit:** `335587bf2e89053da2f3cd3f94be26639bbbeccb`
- **date:** 2026-02-18
- **subject:** `Merge pull request #112 from oracle/feature/data-apis-25-5`

Bump the pin by running `git -C vendor/hospitality-api-docs fetch && git -C vendor/hospitality-api-docs checkout <new-sha>`, then update this README.

## Prerequisites

- `~/go/bin/printing-press` v4.2.2+ ([repo](https://github.com/mvanhorn/cli-printing-press))
- **Node.js / npx** for the Swagger 2 → OpenAPI 3 conversion (`npx -y swagger2openapi`).
- **Go 1.26.3+** is required to *build* the generated CLIs. Generation itself does not require Go. Currently not installed; install when ready to compile.

## Swagger 2 → OpenAPI 3 conversion (required)

Every Oracle Hospitality spec ships as **Swagger 2.0** (`"swagger": "2.0"`), not OpenAPI 3. printing-press v4.2.2 hangs at 99% CPU when handed a Swagger 2 spec — confirmed empirically against `nor1/publishedUpsellOffers.json`. Converting the same spec via `npx swagger2openapi` (npm) and re-running printing-press succeeds in seconds.

The pipeline therefore is:

```
vendor/hospitality-api-docs/rest-api-specs/<sub>/<name>.json   (Swagger 2.0)
        │
        ▼  scripts/convert-specs.sh   (npx swagger2openapi)
.openapi3/<sub>/<name>.json                                    (OpenAPI 3.0)
        │
        ▼  scripts/generate-all.sh    (printing-press generate)
cli/opera-<name>/                                              (Go CLI source)
```

Make targets resolve the conversion as a prerequisite, so `make regen-all` runs `convert-specs` first (idempotent — skips up-to-date targets).

## Usage

### Generation

```bash
make convert-specs               # one-time / after spec bump: Swagger 2 → OpenAPI 3
make dry-run                     # dry-run all 5 (no files written)
make regen-all                   # generate all 5 from scratch
make regen-property-ops          # regen one CLI
```

`convert-specs` is automatically a prerequisite of every `regen-*` and `dry-run` target — you don't have to invoke it explicitly.

### Regeneration that preserves hand-edits (auth overlay etc.)

```bash
make regen-merge-property-ops    # generates fresh into .tmp/, then merge-applies
```

This uses `printing-press regen-merge --apply`. Hand-edited files in `internal/auth/` (and anywhere else with non-templated decls) are flagged TEMPLATED-WITH-ADDITIONS and left untouched — review with `git diff` afterwards.

### Verification (without Go)

```bash
make scorecard-property-ops      # structural scorecard
make scorecard-all               # all 5
make mcp-audit                   # MCP surface audit across all printed CLIs
```

## Auth overlay (post-generate, hand-written)

OPERA Cloud authentication needs more than OpenAPI security schemes can express:

| Component | Source | Header / Use |
|---|---|---|
| OAuth bearer token | `client_credentials` flow against OCIM | `Authorization: Bearer …` |
| Application key | OHIP Developer Portal (per app) | `x-app-key` header on every request |
| Hotel ID | Per-property | `x-hotelid` header |
| Enterprise ID | Customer's OPERA Cloud enterprise | OAuth scope / token request |
| Scope | Static, defined at app registration | OAuth scope |

After first generation, hand-edit `cli/<name>/internal/auth/overlay.go` (or equivalent) in each affected CLI to inject these from env vars:

```
OPERA_OAUTH_CLIENT_ID
OPERA_OAUTH_CLIENT_SECRET
OPERA_OAUTH_SCOPE
OPERA_OAUTH_TOKEN_URL
OPERA_APP_KEY
OPERA_HOTEL_ID
OPERA_ENTERPRISE_ID
```

`make regen-merge-*` preserves these hand-edits across spec updates.

## Status (first pass)

- [x] Repo + pinned submodule
- [x] generate-all.sh + Makefile + README
- [x] Swagger 2 → OpenAPI 3 conversion + dangling-ref fixer
- [x] Dry-run all 5: **3,002 endpoints across 1,065 resources**
- [x] First real generation: 4,062 source files, ~35 MB
- [x] Scorecard sweep:

| CLI | Endpoints | Resources | Score | Grade |
|---|---:|---:|---:|:-:|
| opera-property-ops | 1,033 | 553 | 79/100 | B |
| opera-property-config | 1,945 | 494 | 81/100 | A |
| opera-distribution | 20 | 15 | 79/100 | B |
| opera-nor1 | 2 | 1 | 51/100 | C |
| opera-oauth | 2 | 2 | 51/100 | C |

C grades on nor1/oauth reflect tiny surfaces, not poor generation.

Common gaps to improve (fixable later): `insight` and `mcp_token_efficiency` — both improve with `printing-press --polish` after Go is installed.

- [ ] Auth overlay hand-write (deferred — credentials not yet acquired)
- [ ] Build with Go (deferred — Go not installed)
- [ ] Live API verify against an OHIP sandbox (deferred — credentials not yet acquired)
- [ ] `printing-press bundle` to `.mcpb` for MCP distribution (deferred — needs build)
- [ ] `printing-press --polish` pass to lift `insight` / `mcp_token_efficiency` scores (deferred — needs Go)

## References

- [Printing Press homepage](https://printingpress.dev/)
- [cli-printing-press](https://github.com/mvanhorn/cli-printing-press) — the generator
- [printing-press-library](https://github.com/mvanhorn/printing-press-library) — community CLI catalog
- [oracle/hospitality-api-docs](https://github.com/oracle/hospitality-api-docs) — Oracle's spec repo
- [OHIP Developer Portal docs](https://docs.oracle.com/en/industries/hospitality/integration-platform/ohipu/toc.htm)
- [OCIM client-credentials auth](https://docs.oracle.com/en/industries/hospitality/integration-platform/ohipu/c_authenticating_to_oracle_hospitality_property_apis_ocim.htm)
