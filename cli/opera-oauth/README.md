# Opera Oauth CLI

Combined CLI for multiple API services

Printed by [@PiersThackray](https://github.com/PiersThackray) (DigiGrowthAgency).

## Install

The recommended path installs both the `opera-oauth-pp-cli` binary and the `pp-opera-oauth` agent skill in one shot:

```bash
npx -y @mvanhorn/printing-press install opera-oauth
```

For CLI only (no skill):

```bash
npx -y @mvanhorn/printing-press install opera-oauth --cli-only
```


### Without Node

The generated install path is category-agnostic until this CLI is published. If `npx` is not available before publish, install Node or use the category-specific Go fallback from the public-library entry after publish.

### Pre-built binary

Download a pre-built binary for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/opera-oauth-current). On macOS, clear the Gatekeeper quarantine: `xattr -d com.apple.quarantine <binary>`. On Unix, mark it executable: `chmod +x <binary>`.

<!-- pp-hermes-install-anchor -->
## Install for Hermes

From the Hermes CLI:

```bash
hermes skills install mvanhorn/printing-press-library/cli-skills/pp-opera-oauth --force
```

Inside a Hermes chat session:

```bash
/skills install mvanhorn/printing-press-library/cli-skills/pp-opera-oauth --force
```

## Install for OpenClaw

Tell your OpenClaw agent (copy this):

```
Install the pp-opera-oauth skill from https://github.com/mvanhorn/printing-press-library/tree/main/cli-skills/pp-opera-oauth. The skill defines how its required CLI can be installed.
```

## Quick Start

### 1. Install

See [Install](#install) above.

### 2. Set Up Credentials

Get your API key from your API provider's developer portal. The key typically looks like a long alphanumeric string.

```bash
export OAUTH_OHIP_USERNAME="<paste-your-key>"
```

You can also persist this in your config file at `~/.config/opera-oauth-pp-cli/config.toml`.

### 3. Verify Setup

```bash
opera-oauth-pp-cli doctor
```

This checks your configuration and credentials.

### 4. Try Your First Command

```bash
opera-oauth-pp-cli tokens --grant-type example-value
```

## Usage

Run `opera-oauth-pp-cli --help` for the full command reference and flag list.

## Commands

### opi-token-exchange-tokens

Manage tokens

- **`opera-oauth-pp-cli opi-token-exchange-tokens open-payment-exchange`** - Converts Primary Account Number (PAN) into Token issued by Payment Service Providers

### tokens

Manage tokens

- **`opera-oauth-pp-cli tokens get`** - <p>This is required to access Oracle Hospitality OPERA Cloud REST APIs.  </p><h3>Obtaining a token</h3><p>To obtain a token include the following headers:</p> <ul><li>A Basic authentication header using the base64 hash of your Client ID and Client Secret in the format <code>ClientID:ClientSecret</code> - base64 encoded to the Basic Access Authorization standard</li> <li>Your application key in the <code>x-app-key</code> header</li></ul> <p>And the following body parameters:</p> <h4>Body parameters for obtaining your initial access token</h4> <ul><li><strong>grant_type</strong>.  Required to be "password" or "client_credentials"</strong></li><li><strong>username</strong>.  If grant_type is password, set this to your OPERA Cloud integration username.</strong></li><li><strong>password</strong>.  If grant_type is password, set this to your OPERA Cloud integration user's password.</li> <li><strong>scope</strong>. If grant_type is client_credentials, set this to your assigned scope. </li> </strong></li></ul> <h3>JSON Web Token (JWT)</h3><p> An open standard (<a href="https://tools.ietf.org/html/rfc7519" title="Definition of RFC7519, the standard for JWT tokens">RFC 7519</a>) that defines a compact and self-contained way for securely transmitting information between parties as a JSON object. This information can be verified and trusted because it is digitally signed.</p><p><strong>OperationId:</strong>getToken</p>


## Output Formats

```bash
# Human-readable table (default in terminal, JSON when piped)
opera-oauth-pp-cli tokens --grant-type example-value

# JSON for scripting and agents
opera-oauth-pp-cli tokens --grant-type example-value --json

# Filter to specific fields
opera-oauth-pp-cli tokens --grant-type example-value --json --select id,name,status

# Dry run — show the request without sending
opera-oauth-pp-cli tokens --grant-type example-value --dry-run

# Agent mode — JSON + compact + no prompts in one flag
opera-oauth-pp-cli tokens --grant-type example-value --agent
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

Exit codes: `0` success, `2` usage error, `3` not found, `4` auth error, `5` API error, `7` rate limited, `10` config error.

## Use with Claude Code

Install the focused skill — it auto-installs the CLI on first invocation:

```bash
npx skills add mvanhorn/printing-press-library/cli-skills/pp-opera-oauth -g
```

Then invoke `/pp-opera-oauth <query>` in Claude Code. The skill is the most efficient path — Claude Code drives the CLI directly without an MCP server in the middle.

<details>
<summary>Use as an MCP server in Claude Code (advanced)</summary>

If you'd rather register this CLI as an MCP server in Claude Code, install the MCP binary first:


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Then register it:

```bash
claude mcp add opera-oauth opera-oauth-pp-mcp -e OAUTH_OHIP_USERNAME=<your-key>
```

</details>

## Use with Claude Desktop

This CLI ships an [MCPB](https://github.com/modelcontextprotocol/mcpb) bundle — Claude Desktop's standard format for one-click MCP extension installs (no JSON config required).

To install:

1. Download the `.mcpb` for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/opera-oauth-current).
2. Double-click the `.mcpb` file. Claude Desktop opens and walks you through the install.
3. Fill in `OAUTH_OHIP_USERNAME` when Claude Desktop prompts you.

Requires Claude Desktop 1.0.0 or later. Pre-built bundles ship for macOS Apple Silicon (`darwin-arm64`) and Windows (`amd64`, `arm64`); for other platforms, use the manual config below.

<details>
<summary>Manual JSON config (advanced)</summary>

If you can't use the MCPB bundle (older Claude Desktop, unsupported platform), install the MCP binary and configure it manually.


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Add to your Claude Desktop config (`~/Library/Application Support/Claude/claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "opera-oauth": {
      "command": "opera-oauth-pp-mcp",
      "env": {
        "OAUTH_OHIP_USERNAME": "<your-key>"
      }
    }
  }
}
```

</details>

## Health Check

```bash
opera-oauth-pp-cli doctor
```

Verifies configuration, credentials, and connectivity to the API.

## Configuration

Config file: `~/.config/opera-oauth-pp-cli/config.toml`

Static request headers can be configured under `headers`; per-command header overrides take precedence.

Environment variables:

| Name | Kind | Required | Description |
| --- | --- | --- | --- |
| `OAUTH_OHIP_USERNAME` | per_call | Yes |  |
| `OAUTH_OHIP_PASSWORD` | per_call | Yes | Set to your API credential. |

## Troubleshooting
**Authentication errors (exit code 4)**
- Run `opera-oauth-pp-cli doctor` to check credentials
- Verify the environment variable is set: `echo $OAUTH_OHIP_USERNAME`
**Not found errors (exit code 3)**
- Check the resource ID is correct
- Run the `list` command to see available items

---

Generated by [CLI Printing Press](https://github.com/mvanhorn/cli-printing-press)
