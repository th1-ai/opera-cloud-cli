# Opera Nor1 CLI

An upsell service that can be consumed to display upgrade offers to a hotel guest prior to arrival. Pre-arrival upsells are becoming increasingly important due to the adoption of mobile and kiosk check-in which reduces the opportunity for front-desk upselling. Upgrade offers are based on PRiME(R) AI/ML decision intelligence and OPERA real-time inventory. The service allows instant fulfillment of the upgrade offer.<br /><br /> Compatible with OPERA Cloud release 1.0.0.<br /><br /><p> This document and all content within is available under the Universal Permissive License v 1.0 (https://oss.oracle.com/licenses/upl). Copyright (c) 2020, 2024 Oracle and/or its affiliates.</p>

Learn more at [Opera Nor1](https://docs.oracle.com/en/industries/hospitality/integration_platforms.html).

Printed by [@PiersThackray](https://github.com/PiersThackray) (DigiGrowthAgency).

## Install

The recommended path installs both the `opera-nor1-pp-cli` binary and the `pp-opera-nor1` agent skill in one shot:

```bash
npx -y @mvanhorn/printing-press install opera-nor1
```

For CLI only (no skill):

```bash
npx -y @mvanhorn/printing-press install opera-nor1 --cli-only
```


### Without Node

The generated install path is category-agnostic until this CLI is published. If `npx` is not available before publish, install Node or use the category-specific Go fallback from the public-library entry after publish.

### Pre-built binary

Download a pre-built binary for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/opera-nor1-current). On macOS, clear the Gatekeeper quarantine: `xattr -d com.apple.quarantine <binary>`. On Unix, mark it executable: `chmod +x <binary>`.

<!-- pp-hermes-install-anchor -->
## Install for Hermes

From the Hermes CLI:

```bash
hermes skills install mvanhorn/printing-press-library/cli-skills/pp-opera-nor1 --force
```

Inside a Hermes chat session:

```bash
/skills install mvanhorn/printing-press-library/cli-skills/pp-opera-nor1 --force
```

## Install for OpenClaw

Tell your OpenClaw agent (copy this):

```
Install the pp-opera-nor1 skill from https://github.com/mvanhorn/printing-press-library/tree/main/cli-skills/pp-opera-nor1. The skill defines how its required CLI can be installed.
```

## Quick Start

### 1. Install

See [Install](#install) above.

### 2. Verify Setup

```bash
opera-nor1-pp-cli doctor
```

This checks your configuration.

### 3. Try Your First Command

```bash
opera-nor1-pp-cli upsell-offers get mock-value mock-value --arrival-date 2026-01-15
```

## Usage

Run `opera-nor1-pp-cli --help` for the full command reference and flag list.

## Commands

### upsell-offers

Manage upsell offers

- **`opera-nor1-pp-cli upsell-offers get`** - This API will allow a user to retrieve a retrieve a list of available upsell offers based on the search criteria specified in the request body, inventory availability and current reservation details. <p><strong>OperationId:</strong> getUpsellOffers</p>
- **`opera-nor1-pp-cli upsell-offers post`** - This API will allow a user to update a reservation with an offer selected from the list of available upsell offers based on the unique offer id specified in the request body. <p><strong>OperationId:</strong> postUpsellOffers</p>


## Output Formats

```bash
# Human-readable table (default in terminal, JSON when piped)
opera-nor1-pp-cli upsell-offers get mock-value mock-value --arrival-date 2026-01-15

# JSON for scripting and agents
opera-nor1-pp-cli upsell-offers get mock-value mock-value --arrival-date 2026-01-15 --json

# Filter to specific fields
opera-nor1-pp-cli upsell-offers get mock-value mock-value --arrival-date 2026-01-15 --json --select id,name,status

# Dry run — show the request without sending
opera-nor1-pp-cli upsell-offers get mock-value mock-value --arrival-date 2026-01-15 --dry-run

# Agent mode — JSON + compact + no prompts in one flag
opera-nor1-pp-cli upsell-offers get mock-value mock-value --arrival-date 2026-01-15 --agent
```

## Agent Usage

This CLI is designed for AI agent consumption:

- **Non-interactive** - never prompts, every input is a flag
- **Pipeable** - `--json` output to stdout, errors to stderr
- **Filterable** - `--select id,name` returns only fields you need
- **Previewable** - `--dry-run` shows the request without sending
- **Explicit retries** - add `--idempotent` to create retries when a no-op success is acceptable
- **Confirmable** - `--yes` for explicit confirmation of destructive actions
- **Piped input** - write commands can accept structured input when their help lists `--stdin`
- **Agent-safe by default** - no colors or formatting unless `--human-friendly` is set

Exit codes: `0` success, `2` usage error, `3` not found, `5` API error, `7` rate limited, `10` config error.

## Use with Claude Code

Install the focused skill — it auto-installs the CLI on first invocation:

```bash
npx skills add mvanhorn/printing-press-library/cli-skills/pp-opera-nor1 -g
```

Then invoke `/pp-opera-nor1 <query>` in Claude Code. The skill is the most efficient path — Claude Code drives the CLI directly without an MCP server in the middle.

<details>
<summary>Use as an MCP server in Claude Code (advanced)</summary>

If you'd rather register this CLI as an MCP server in Claude Code, install the MCP binary first:


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Then register it:

```bash
claude mcp add opera-nor1 opera-nor1-pp-mcp
```

</details>

## Use with Claude Desktop

This CLI ships an [MCPB](https://github.com/modelcontextprotocol/mcpb) bundle — Claude Desktop's standard format for one-click MCP extension installs (no JSON config required).

To install:

1. Download the `.mcpb` for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/opera-nor1-current).
2. Double-click the `.mcpb` file. Claude Desktop opens and walks you through the install.

Requires Claude Desktop 1.0.0 or later. Pre-built bundles ship for macOS Apple Silicon (`darwin-arm64`) and Windows (`amd64`, `arm64`); for other platforms, use the manual config below.

<details>
<summary>Manual JSON config (advanced)</summary>

If you can't use the MCPB bundle (older Claude Desktop, unsupported platform), install the MCP binary and configure it manually.


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Add to your Claude Desktop config (`~/Library/Application Support/Claude/claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "opera-nor1": {
      "command": "opera-nor1-pp-mcp"
    }
  }
}
```

</details>

## Health Check

```bash
opera-nor1-pp-cli doctor
```

Verifies configuration and connectivity to the API.

## Configuration

Config file: `~/.config/nor1-integrated-upsell-pp-cli/config.toml`

Static request headers can be configured under `headers`; per-command header overrides take precedence.

## Troubleshooting
**Not found errors (exit code 3)**
- Check the resource ID is correct
- Run the `list` command to see available items

---

Generated by [CLI Printing Press](https://github.com/mvanhorn/cli-printing-press)
