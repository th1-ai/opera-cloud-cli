---
name: pp-opera-distribution
description: "Printing Press CLI for Opera Distribution. Combined CLI for multiple API services"
author: "DigiGrowthAgency"
license: "Apache-2.0"
argument-hint: "<command> [args] | install cli|mcp"
allowed-tools: "Read Bash"
metadata:
  openclaw:
    requires:
      bins:
        - opera-distribution-pp-cli
---

# Opera Distribution — Printing Press CLI

## Prerequisites: Install the CLI

This skill drives the `opera-distribution-pp-cli` binary. **You must verify the CLI is installed before invoking any command from this skill.** If it is missing, install it first:

1. Install via the Printing Press installer:
   ```bash
   npx -y @mvanhorn/printing-press install opera-distribution --cli-only
   ```
2. Verify: `opera-distribution-pp-cli --version`
3. Ensure `$GOPATH/bin` (or `$HOME/go/bin`) is on `$PATH`.

If the `npx` install fails before this CLI has a public-library category, install Node or use the category-specific Go fallback after publish.

If `--version` reports "command not found" after install, the install step did not put the binary on `$PATH`. Do not proceed with skill commands until verification succeeds.

Combined CLI for multiple API services

## Command Reference

**hotels** — Manage hotels

- `opera-distribution-pp-cli hotels get-properties-summary` — Retrieve list of property information for all properties actively mapped to a single channel code....
- `opera-distribution-pp-cli hotels get-property-info` — Retrieve property information for a single property. <p><strong>OperationId:</strong>getPropertyInfo</p>

**opera-cloud-distribution-hotels** — Manage hotels

- `opera-distribution-pp-cli opera-cloud-distribution-hotels` — List the availability status and rate range at multiple properties for given list of properties....

**opera-cloud-distribution-reservations** — Manage reservations

- `opera-distribution-pp-cli opera-cloud-distribution-reservations get-notif` — <p>Get a reservation</p> <p><strong>OperationId:</strong>getReservationNotif</p>
- `opera-distribution-pp-cli opera-cloud-distribution-reservations post-notif` — <p>Deliver a new reservation from an external system.</p> <p><strong>OperationId:</strong>postReservationNotif</p>
- `opera-distribution-pp-cli opera-cloud-distribution-reservations put-notif` — <p>Deliver a modification of reservation from an external system.</p>...

**property-controls** — Manage property controls

- `opera-distribution-pp-cli property-controls <hotelCode>` — Fetch Channel Property Controls for a given property for given channel....

**property-status** — Manage property status

- `opera-distribution-pp-cli property-status get` — Retrieve property status for a given channel. <p><strong>OperationId:</strong>getPropertyStatus</p>
- `opera-distribution-pp-cli property-status put` — Modify property status for given property for given channel. <p><strong>OperationId:</strong>putPropertyStatus</p>

**reservations** — Reservation API

- `opera-distribution-pp-cli reservations post` — <p>This API allows the user to Create Reservations.</p> <p><strong>OperationId:</strong>postReservation</p>
- `opera-distribution-pp-cli reservations put` — Use this to update an existing reservation for a hotel, such as adding comments, changing the number of guests....

**token** — Manage token

- `opera-distribution-pp-cli token` — <p>This is required to access the OPERA Cloud Distribution REST APIs.</p> <h3>Obtaining a token</h3> <p>To obtain a...


### Finding the right command

When you know what you want to do but not which command does it, ask the CLI directly:

```bash
opera-distribution-pp-cli which "<capability in your own words>"
```

`which` resolves a natural-language capability query to the best matching command from this CLI's curated feature index. Exit code `0` means at least one match; exit code `2` means no confident match — fall back to `--help` or use a narrower query.

## Auth Setup

Store your access token:

```bash
opera-distribution-pp-cli auth set-token YOUR_TOKEN_HERE
```

Or set `OPERA_CLOUD_DISTRIBUTION_TOKEN` as an environment variable.

Run `opera-distribution-pp-cli doctor` to verify setup.

## Agent Mode

Add `--agent` to any command. Expands to: `--json --compact --no-input --no-color --yes`.

- **Pipeable** — JSON on stdout, errors on stderr
- **Filterable** — `--select` keeps a subset of fields. Dotted paths descend into nested structures; arrays traverse element-wise. Critical for keeping context small on verbose APIs:

  ```bash
  opera-distribution-pp-cli property-controls mock-value --agent --select id,name,status
  ```
- **Previewable** — `--dry-run` shows the request without sending
- **Offline-friendly** — sync/search commands can use the local SQLite store when available
- **Non-interactive** — never prompts, every input is a flag
- **Explicit retries** — use `--idempotent` only when an already-existing create should count as success

### Response envelope

Commands that read from the local store or the API wrap output in a provenance envelope:

```json
{
  "meta": {"source": "live" | "local", "synced_at": "...", "reason": "..."},
  "results": <data>
}
```

Parse `.results` for data and `.meta.source` to know whether it's live or local. A human-readable `N results (live)` summary is printed to stderr only when stdout is a terminal — piped/agent consumers get pure JSON on stdout.

## Agent Feedback

When you (or the agent) notice something off about this CLI, record it:

```
opera-distribution-pp-cli feedback "the --since flag is inclusive but docs say exclusive"
opera-distribution-pp-cli feedback --stdin < notes.txt
opera-distribution-pp-cli feedback list --json --limit 10
```

Entries are stored locally at `~/.opera-distribution-pp-cli/feedback.jsonl`. They are never POSTed unless `OPERA_DISTRIBUTION_FEEDBACK_ENDPOINT` is set AND either `--send` is passed or `OPERA_DISTRIBUTION_FEEDBACK_AUTO_SEND=true`. Default behavior is local-only.

Write what *surprised* you, not a bug report. Short, specific, one line: that is the part that compounds.

## Output Delivery

Every command accepts `--deliver <sink>`. The output goes to the named sink in addition to (or instead of) stdout, so agents can route command results without hand-piping. Three sinks are supported:

| Sink | Effect |
|------|--------|
| `stdout` | Default; write to stdout only |
| `file:<path>` | Atomically write output to `<path>` (tmp + rename) |
| `webhook:<url>` | POST the output body to the URL (`application/json` or `application/x-ndjson` when `--compact`) |

Unknown schemes are refused with a structured error naming the supported set. Webhook failures return non-zero and log the URL + HTTP status on stderr.

## Named Profiles

A profile is a saved set of flag values, reused across invocations. Use it when a scheduled agent calls the same command every run with the same configuration - HeyGen's "Beacon" pattern.

```
opera-distribution-pp-cli profile save briefing --json
opera-distribution-pp-cli --profile briefing property-controls mock-value
opera-distribution-pp-cli profile list --json
opera-distribution-pp-cli profile show briefing
opera-distribution-pp-cli profile delete briefing --yes
```

Explicit flags always win over profile values; profile values win over defaults. `agent-context` lists all available profiles under `available_profiles` so introspecting agents discover them at runtime.

## Exit Codes

| Code | Meaning |
|------|---------|
| 0 | Success |
| 2 | Usage error (wrong arguments) |
| 3 | Resource not found |
| 4 | Authentication required |
| 5 | API error (upstream issue) |
| 7 | Rate limited (wait and retry) |
| 10 | Config error |

## Argument Parsing

Parse `$ARGUMENTS`:

1. **Empty, `help`, or `--help`** → show `opera-distribution-pp-cli --help` output
2. **Starts with `install`** → ends with `mcp` → MCP installation; otherwise → see Prerequisites above
3. **Anything else** → Direct Use (execute as CLI command with `--agent`)

## MCP Server Installation

Install the MCP binary from this CLI's published public-library entry or pre-built release, then register it:

```bash
claude mcp add opera-distribution-pp-mcp -- opera-distribution-pp-mcp
```

Verify: `claude mcp list`

## Direct Use

1. Check if installed: `which opera-distribution-pp-cli`
   If not found, offer to install (see Prerequisites at the top of this skill).
2. Match the user query to the best command from the Unique Capabilities and Command Reference above.
3. Execute with the `--agent` flag:
   ```bash
   opera-distribution-pp-cli <command> [subcommand] [args] --agent
   ```
4. If ambiguous, drill into subcommand help: `opera-distribution-pp-cli <command> --help`.
