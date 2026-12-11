# claude-parity

Makes Antigravity (Gemini) work the way Claude Code does: same working style, safety and git rules, graphify workflow, and personal skills.

## What's inside

| Path | Installs to | What it is |
|------|-------------|------------|
| `plugin/rules/AGENTS.md` | `~/.gemini/config/plugins/claude-parity/` | Working-style rules (communication, coding, safety, git, graphify) |
| `plugin/plugin.json` | same | Plugin manifest |
| `plugin/mcp_config.json` | same | Cloudflare MCP server (`https://mcp.cloudflare.com/mcp`) |
| `skills/graphify` | `~/.gemini/config/skills/graphify` | graphify skill (Antigravity copy, v0.9.121) |
| `skills/impeccable` | `~/.gemini/config/skills/impeccable` | impeccable UI design skill (Antigravity copy, v4.8.0) |

## Install on a new device

```powershell
git clone <this repo> claude-parity
```

```powershell
powershell -ExecutionPolicy Bypass -File .\claude-parity\install.ps1
```

Then restart Antigravity. Existing copies are moved to `~/.gemini/parity-backup-<timestamp>/`, not deleted.

## Needs on the machine

- Antigravity installed.
- graphify CLI for the graphify skill: `pip install graphifyy`.
- impeccable downloads its own binary on first use.

## Known issue

Antigravity logs `OAuth setup failed for claude-parity_cloudflare` at startup, so the Cloudflare tools from `mcp_config.json` don't load. Kept on purpose; the official Antigravity Cloudflare plugin is the working alternative.

## Updating the repo from this machine

Copy the live files back, then commit:

```powershell
Copy-Item -Recurse -Force "$HOME\.gemini\config\plugins\claude-parity\*" .\plugin\
```
