# Opera Distribution CLI

Combined CLI for multiple API services

Printed by [@PiersThackray](https://github.com/PiersThackray) (DigiGrowthAgency).

## Install

The recommended path installs both the `opera-distribution-pp-cli` binary and the `pp-opera-distribution` agent skill in one shot:

```bash
npx -y @mvanhorn/printing-press install opera-distribution
```

For CLI only (no skill):

```bash
npx -y @mvanhorn/printing-press install opera-distribution --cli-only
```


### Without Node

The generated install path is category-agnostic until this CLI is published. If `npx` is not available before publish, install Node or use the category-specific Go fallback from the public-library entry after publish.

### Pre-built binary

Download a pre-built binary for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/opera-distribution-current). On macOS, clear the Gatekeeper quarantine: `xattr -d com.apple.quarantine <binary>`. On Unix, mark it executable: `chmod +x <binary>`.

<!-- pp-hermes-install-anchor -->
## Install for Hermes

From the Hermes CLI:

```bash
hermes skills install mvanhorn/printing-press-library/cli-skills/pp-opera-distribution --force
```

Inside a Hermes chat session:

```bash
/skills install mvanhorn/printing-press-library/cli-skills/pp-opera-distribution --force
```

## Install for OpenClaw

Tell your OpenClaw agent (copy this):

```
Install the pp-opera-distribution skill from https://github.com/mvanhorn/printing-press-library/tree/main/cli-skills/pp-opera-distribution. The skill defines how its required CLI can be installed.
```

## Quick Start

### 1. Install

See [Install](#install) above.

### 2. Set Up Credentials

Get your access token from your API provider's developer portal, then store it:

```bash
opera-distribution-pp-cli auth set-token YOUR_TOKEN_HERE
```

Or set it via environment variable:

```bash
export OPERA_CLOUD_DISTRIBUTION_TOKEN="your-token-here"
```

### 3. Verify Setup

```bash
opera-distribution-pp-cli doctor
```

This checks your configuration and credentials.

### 4. Try Your First Command

```bash
opera-distribution-pp-cli property-controls mock-value
```

## Usage

Run `opera-distribution-pp-cli --help` for the full command reference and flag list.

## Commands

### hotels

Manage hotels

- **`opera-distribution-pp-cli hotels get-properties-summary`** - Retrieve list of property information for all properties actively mapped to a single channel code.  <p><strong>OperationId:</strong>getPropertiesSummary</p>
- **`opera-distribution-pp-cli hotels get-property-info`** - Retrieve property information for a single property. <p><strong>OperationId:</strong>getPropertyInfo</p>

### opera-cloud-distribution-hotels

Manage hotels

- **`opera-distribution-pp-cli opera-cloud-distribution-hotels get-properties`** - List the availability status and rate range at multiple properties for given list of properties. <p><strong>OperationId:</strong>getProperties</p>

### opera-cloud-distribution-reservations

Manage reservations

- **`opera-distribution-pp-cli opera-cloud-distribution-reservations get-notif`** - <p>Get a reservation</p> <p><strong>OperationId:</strong>getReservationNotif</p>
- **`opera-distribution-pp-cli opera-cloud-distribution-reservations post-notif`** - <p>Deliver a new reservation from an external system.</p> <p><strong>OperationId:</strong>postReservationNotif</p>
- **`opera-distribution-pp-cli opera-cloud-distribution-reservations put-notif`** - <p>Deliver a modification of reservation from an external system.</p> <p><strong>OperationId:</strong>putReservationNotif</p>

### property-controls

Manage property controls

- **`opera-distribution-pp-cli property-controls get`** - Fetch Channel Property Controls for a given property for given channel. <p><strong>OperationId:</strong>getPropertyControls</p>

### property-status

Manage property status

- **`opera-distribution-pp-cli property-status get`** - Retrieve property status for a given channel. <p><strong>OperationId:</strong>getPropertyStatus</p>
- **`opera-distribution-pp-cli property-status put`** - Modify property status for given property for given channel. <p><strong>OperationId:</strong>putPropertyStatus</p>

### reservations

Reservation API

- **`opera-distribution-pp-cli reservations post`** - <p>This API allows the user to Create Reservations.</p> <p><strong>OperationId:</strong>postReservation</p>
- **`opera-distribution-pp-cli reservations put`** - Use this to update an existing reservation for a hotel, such as adding comments, changing the number of guests.   There are many fields in putReservation defined by ListOfValues; ensure you have reviewed ListOfValues APIs in order successfully to use putReservation. <p><strong>OperationId:</strong>putReservation</p>

### token

Manage token

- **`opera-distribution-pp-cli token get`** - <p>This is required to access the OPERA Cloud Distribution REST APIs.</p> <h3>Obtaining a token</h3> <p>To obtain a token include the following body parameters:</p> <ul> <li><strong>username</strong>.  set this to your OPERA Cloud Distribution username.</strong></li> <li><strong>password</strong>.  Set this to your OPERA Cloud Distribution user's password.</li> </ul></p><p><strong>OperationId:</strong>getToken</p>


## Output Formats

```bash
# Human-readable table (default in terminal, JSON when piped)
opera-distribution-pp-cli property-controls mock-value

# JSON for scripting and agents
opera-distribution-pp-cli property-controls mock-value --json

# Filter to specific fields
opera-distribution-pp-cli property-controls mock-value --json --select id,name,status

# Dry run — show the request without sending
opera-distribution-pp-cli property-controls mock-value --dry-run

# Agent mode — JSON + compact + no prompts in one flag
opera-distribution-pp-cli property-controls mock-value --agent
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
- **Offline-friendly** - sync/search commands can use the local SQLite store when available
- **Agent-safe by default** - no colors or formatting unless `--human-friendly` is set

Exit codes: `0` success, `2` usage error, `3` not found, `4` auth error, `5` API error, `7` rate limited, `10` config error.

## Use with Claude Code

Install the focused skill — it auto-installs the CLI on first invocation:

```bash
npx skills add mvanhorn/printing-press-library/cli-skills/pp-opera-distribution -g
```

Then invoke `/pp-opera-distribution <query>` in Claude Code. The skill is the most efficient path — Claude Code drives the CLI directly without an MCP server in the middle.

<details>
<summary>Use as an MCP server in Claude Code (advanced)</summary>

If you'd rather register this CLI as an MCP server in Claude Code, install the MCP binary first:


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Then register it:

```bash
claude mcp add opera-distribution opera-distribution-pp-mcp -e OPERA_CLOUD_DISTRIBUTION_TOKEN=<your-token>
```

</details>

## Use with Claude Desktop

This CLI ships an [MCPB](https://github.com/modelcontextprotocol/mcpb) bundle — Claude Desktop's standard format for one-click MCP extension installs (no JSON config required).

To install:

1. Download the `.mcpb` for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/opera-distribution-current).
2. Double-click the `.mcpb` file. Claude Desktop opens and walks you through the install.
3. Fill in `OPERA_CLOUD_DISTRIBUTION_TOKEN` when Claude Desktop prompts you.

Requires Claude Desktop 1.0.0 or later. Pre-built bundles ship for macOS Apple Silicon (`darwin-arm64`) and Windows (`amd64`, `arm64`); for other platforms, use the manual config below.

<details>
<summary>Manual JSON config (advanced)</summary>

If you can't use the MCPB bundle (older Claude Desktop, unsupported platform), install the MCP binary and configure it manually.


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Add to your Claude Desktop config (`~/Library/Application Support/Claude/claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "opera-distribution": {
      "command": "opera-distribution-pp-mcp",
      "env": {
        "OPERA_CLOUD_DISTRIBUTION_TOKEN": "<your-key>"
      }
    }
  }
}
```

</details>

## Health Check

```bash
opera-distribution-pp-cli doctor
```

Verifies configuration, credentials, and connectivity to the API.

## Configuration

Config file: `~/.config/opera-distribution-pp-cli/config.toml`

Static request headers can be configured under `headers`; per-command header overrides take precedence.

Environment variables:

| Name | Kind | Required | Description |
| --- | --- | --- | --- |
| `OPERA_CLOUD_DISTRIBUTION_TOKEN` | per_call | Yes | Set to your API credential. |

## Troubleshooting
**Authentication errors (exit code 4)**
- Run `opera-distribution-pp-cli doctor` to check credentials
- Verify the environment variable is set: `echo $OPERA_CLOUD_DISTRIBUTION_TOKEN`
**Not found errors (exit code 3)**
- Check the resource ID is correct
- Run the `list` command to see available items

---

Generated by [CLI Printing Press](https://github.com/mvanhorn/cli-printing-press)
