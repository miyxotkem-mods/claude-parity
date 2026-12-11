# claude-parity

Makes Antigravity behave like Claude Code: same working style and rules, ponytail, superpowers, graphify and impeccable skills, and the same connectors. Everything of its own lives in one plugin, so it can be disabled or removed in one move.

**Which instructions are yours:**
- **Antigravity** (or any non-Claude agent): follow this README only. **Ignore the `claude/` folder** — it sets up Claude Code and must not be applied to you.
- **Claude Code**: ignore this README and `setup.ps1`; follow `claude/agent-setup.md` instead.

## Before you start (the user does this)

- Antigravity installed and signed in.
- Git for Windows, Node.js LTS (for Playwright), Python 3.12 + pip (for graphify).
- Signed in to GitHub (`gh auth login`) with an account that can read the private repo `miyxotkem-mods/claude-parity`.

## Setup (for the Antigravity agent)

If you were given this repo's link and asked to set it up, on Windows:

1. Clone this repo to a temporary folder.
2. Run the dry run and show the user its output as your plan, plus the settings in step 5:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\setup.ps1 -DryRun
   ```
   Lines say `INSTALL` or `SKIP ... (already installed)`. **Wait for the user's "ok" before changing anything.** If a prerequisite above is missing, tell the user; don't download installers yourself.
3. Run it for real:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\setup.ps1
   ```
   It must end with `Done.` If it prints `FAILED: ...`, show that line and the output above it.
4. Don't create or edit `~/.gemini/GEMINI.md` (ponytail's Gemini CLI extension covers it), and don't touch `~/.gemini/settings.json` or `~/.gemini/config/hooks.json` (Orca hooks live there).
5. Settings: the user changes these in Antigravity's settings (or you do, if you have a settings tool and they said ok):
   - Default model: newest **Claude Opus** if offered, else the strongest Gemini.
   - Theme dark, notifications on.
   - Terminal commands: ask/review. Never auto-run everything.
6. Report as a table: item | status (done / already existed / skipped + why) | what the user must do by hand. Then tell the user to restart Antigravity, sign in to the connectors (Gmail, Drive, Docs, Sheets, Slides, Calendar, Canva, Figma, Supabase, Cloudflare, Firebase), and start a new conversation so the rules load.

The clone can be deleted afterwards: `agy plugin install` copies the plugin into `~/.gemini/config/plugins/claude-parity`.

Only want this plugin, not the others? `agy plugin install <this repo's URL>` is enough.

## What gets installed

| What | Gives you |
|------|-----------|
| This repo as plugin `claude-parity` | `rules/AGENTS.md` (always-on working style, coding, safety, git, graphify rules + Claude→Antigravity tool-name map), skills `graphify` and `impeccable`, MCP servers Cloudflare and Playwright |
| `ponytail` (github.com/DietrichGebert/ponytail) | ponytail skills and commands |
| `superpowers` (partners) | brainstorming, debugging, TDD, plan skills |
| `canva`, `figma`, `supabase`, `cloudflare` (partners) | same connectors as Claude |
| `gmail`, `gdrive`, `gdocs`, `gsheets`, `gslides`, `gcalendar` (official) | same connectors as Claude |
| `firebase`, `gemini-api` (official) | Firebase and Gemini API tools |
| `pip install graphifyy` (if `graphify` is missing) | CLI the graphify skill runs |
| Gemini CLI extension `ponytail` (if `gemini` is installed and it is missing) | ponytail rules in every Gemini CLI session (used by agy-delegate). Replaces a hand-made `~/.gemini/GEMINI.md`; don't create one. |

Plugins already installed are skipped; `claude-parity` itself is always reinstalled so the newest version lands.

## Not included, and why

- **Hooks** (graphify guard, impeccable detector): graphify has no Antigravity hook (`graphify antigravity install` only writes rules), and impeccable's installer set up no Antigravity hook on the source machine either. The rules in `AGENTS.md` cover the graphify workflow instead.
- **Notion**: no Antigravity plugin installed on the source machine to copy from. Add it from Antigravity's plugin list if needed.
- **Claude-only things**: skins, token-rings, theme-examples, agy-delegate (it delegates *to* Antigravity), Claude app built-ins (Claude Docs, artifacts, computer use, scheduled tasks).
- Antigravity user settings, permission grants and Orca hooks are machine-specific.

## Known limits

- Antigravity logs `OAuth setup failed for claude-parity_cloudflare` at startup; the official `cloudflare` plugin covers Cloudflare instead.
- graphify's `SKILL.md` is 52 KB; Antigravity loads only the first 24 KB of it.
- If Playwright is already set up globally (`~/.gemini/config/mcp_config.json`), Antigravity will show it twice; disable one.
- Windows only (`setup.ps1`). On macOS/Linux run the same `agy plugin install` lines by hand.

## Updating

Edit files here, bump `version` in `plugin.json`, commit, push. On a machine, re-run `setup.ps1` (or `agy plugin install <URL>`).
