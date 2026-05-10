---
name: pp-opera-oauth
description: "Printing Press CLI for Opera Oauth. Combined CLI for multiple API services"
author: "DigiGrowthAgency"
license: "Apache-2.0"
argument-hint: "<command> [args] | install cli|mcp"
allowed-tools: "Read Bash"
metadata:
  openclaw:
    requires:
      bins:
        - opera-oauth-pp-cli
---

# Opera Oauth — Printing Press CLI

## Prerequisites: Install the CLI

This skill drives the `opera-oauth-pp-cli` binary. **You must verify the CLI is installed before invoking any command from this skill.** If it is missing, install it first:

1. Install via the Printing Press installer:
   ```bash
   npx -y @mvanhorn/printing-press install opera-oauth --cli-only
   ```
2. Verify: `opera-oauth-pp-cli --version`
3. Ensure `$GOPATH/bin` (or `$HOME/go/bin`) is on `$PATH`.

If the `npx` install fails before this CLI has a public-library category, install Node or use the category-specific Go fallback after publish.

If `--version` reports "command not found" after install, the install step did not put the binary on `$PATH`. Do not proceed with skill commands until verification succeeds.

Combined CLI for multiple API services

## Command Reference

**opi-token-exchange-tokens** — Manage tokens

- `opera-oauth-pp-cli opi-token-exchange-tokens <hotelCode>` — Converts Primary Account Number (PAN) into Token issued by Payment Service Providers

**tokens** — Manage tokens

- `opera-oauth-pp-cli tokens` — <p>This is required to access Oracle Hospitality OPERA Cloud REST APIs. </p><h3>Obtaining a token</h3><p>To obtain a...


### Finding the right command

When you know what you want to do but not which command does it, ask the CLI directly:

```bash
opera-oauth-pp-cli which "<capability in your own words>"
```

`which` resolves a natural-language capability query to the best matching command from this CLI's curated feature index. Exit code `0` means at least one match; exit code `2` means no confident match — fall back to `--help` or use a narrower query.

## Auth Setup
Set your API key via environment variable:

```bash
export OAUTH_OHIP_USERNAME="<your-key>"
```

Or persist it in `~/.config/opera-oauth-pp-cli/config.toml`.

Run `opera-oauth-pp-cli doctor` to verify setup.

## Agent Mode

Add `--agent` to any command. Expands to: `--json --compact --no-input --no-color --yes`.

- **Pipeable** — JSON on stdout, errors on stderr
- **Filterable** — `--select` keeps a subset of fields. Dotted paths descend into nested structures; arrays traverse element-wise. Critical for keeping context small on verbose APIs:

  ```bash
  opera-oauth-pp-cli tokens --grant-type example-value --agent --select id,name,status
  ```
- **Previewable** — `--dry-run` shows the request without sending
- **Non-interactive** — never prompts, every input is a flag
- **Explicit retries** — use `--idempotent` only when an already-existing create should count as success

## Agent Feedback

When you (or the agent) notice something off about this CLI, record it:

```
opera-oauth-pp-cli feedback "the --since flag is inclusive but docs say exclusive"
opera-oauth-pp-cli feedback --stdin < notes.txt
opera-oauth-pp-cli feedback list --json --limit 10
```

Entries are stored locally at `~/.opera-oauth-pp-cli/feedback.jsonl`. They are never POSTed unless `OPERA_OAUTH_FEEDBACK_ENDPOINT` is set AND either `--send` is passed or `OPERA_OAUTH_FEEDBACK_AUTO_SEND=true`. Default behavior is local-only.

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
opera-oauth-pp-cli profile save briefing --json
opera-oauth-pp-cli --profile briefing tokens --grant-type example-value
opera-oauth-pp-cli profile list --json
opera-oauth-pp-cli profile show briefing
opera-oauth-pp-cli profile delete briefing --yes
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

1. **Empty, `help`, or `--help`** → show `opera-oauth-pp-cli --help` output
2. **Starts with `install`** → ends with `mcp` → MCP installation; otherwise → see Prerequisites above
3. **Anything else** → Direct Use (execute as CLI command with `--agent`)

## MCP Server Installation

Install the MCP binary from this CLI's published public-library entry or pre-built release, then register it:

```bash
claude mcp add opera-oauth-pp-mcp -- opera-oauth-pp-mcp
```

Verify: `claude mcp list`

## Direct Use

1. Check if installed: `which opera-oauth-pp-cli`
   If not found, offer to install (see Prerequisites at the top of this skill).
2. Match the user query to the best command from the Unique Capabilities and Command Reference above.
3. Execute with the `--agent` flag:
   ```bash
   opera-oauth-pp-cli <command> [subcommand] [args] --agent
   ```
4. If ambiguous, drill into subcommand help: `opera-oauth-pp-cli <command> --help`.
