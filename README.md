# claude-parity

Makes Antigravity behave like Claude Code: same working style, ponytail mode always on, superpowers, graphify and impeccable skills, and the same connectors.

## Setup (for the Antigravity agent)

If you were given this repo's link and asked to set it up, do exactly this on Windows:

1. Clone this repo to a temporary folder.
2. In that folder run:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\setup.ps1
   ```
3. It must end with `Done.` If it prints `FAILED: ...`, show the user that line and the output above it.
4. Tell the user to restart Antigravity and sign in to the connectors (Gmail, Drive, Docs, Calendar, Canva, Figma, Supabase, Cloudflare) when asked.

The clone can be deleted afterwards: `agy plugin install` copies the plugin into `~/.gemini/config/plugins/claude-parity`.

Only want this plugin, not the others? `agy plugin install <this repo's URL>` is enough.

## What setup.ps1 installs

| What | Gives you |
|------|-----------|
| This repo as plugin `claude-parity` | `rules/AGENTS.md` (Claude Code working style, safety, git, graphify rules), `rules/ponytail.md` (ponytail always on), skills `graphify` and `impeccable`, MCP servers Cloudflare and Playwright |
| `ponytail` from github.com/DietrichGebert/ponytail | ponytail skills and commands |
| `superpowers` (partners marketplace) | brainstorming, debugging, TDD, plans skills |
| `canva`, `figma`, `supabase`, `cloudflare` (partners) | same connectors as Claude |
| `gmail`, `gdrive`, `gdocs`, `gcalendar` (official) | same connectors as Claude |
| `pip install graphifyy` (only if `graphify` is missing) | CLI the graphify skill runs |

Not included on purpose: Antigravity user settings and permission grants, and Orca hooks (machine-specific).

## Known limits

- Antigravity logs `OAuth setup failed for claude-parity_cloudflare` at startup; the official `cloudflare` plugin covers Cloudflare instead.
- graphify's `SKILL.md` is 52 KB; Antigravity loads only the first 24 KB of it.
- Windows only (`setup.ps1`). On macOS/Linux run the same `agy plugin install` lines by hand.

## Updating

Edit files here, commit, push. On a machine, re-run `setup.ps1` (or `agy plugin install <URL>`) to pull the new version.
