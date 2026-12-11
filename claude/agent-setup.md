# Claude Code setup — make a new account/machine behave like my main Claude

> **STOP if you are not Claude Code.** This file is only for Claude Code. If you are Antigravity, Gemini or any other agent: do nothing from this file and follow `README.md` at the repo root instead.

> **Người dùng:** đưa Claude Code (tài khoản/máy mới) link repo `https://github.com/miyxotkem-mods/claude-parity` kèm câu: *"Làm theo claude/agent-setup.md trong repo này để setup cho tui."* (hoặc gửi nguyên file này). Trước đó, tự làm Phần A — Claude không làm được.
> Cập nhật lần cuối: 2026-12-12. Nguồn: cấu hình thật trên tài khoản chính (Windows).
> Antigravity không dùng file này — nó làm theo `README.md` ở gốc repo.

---

## Phần A — Người dùng tự làm (Claude không được/không thể làm)

1. **Tài khoản & app:** đăng nhập claude.ai Pro/Max → desktop app, tab Code. Không bao giờ copy file token đăng nhập (`~/.claude/.credentials.json`) sang máy/tài khoản khác.
2. **Phần mềm nền:** Git for Windows, Node.js LTS, Python 3.12 + pip. (Tuỳ chọn: `agy` và `gemini` CLI + đăng nhập Google, chỉ cần cho agy-delegate.)
3. **Connectors claude.ai** (Settings → Connectors, bạn tự bấm kết nối; cùng tài khoản thì tự có sẵn): Supabase, Google Drive, Google Docs, Google Sheets, Google Slides, Gmail, Google Calendar, Canva, Notion. Không cần "Cloudflare Developer Platform" (bản Workers Bindings cũ, deprecated — tài khoản chính vẫn còn bật nhưng không cần).
4. **Trong app:** bật Computer use trong Settings; (tuỳ chọn) extension Claude in Chrome; plugin **design** trên claude.ai (Figma đăng nhập; Slack, Linear, Atlassian, Intercom, Notion của plugin này để chưa đăng nhập, chỉ authorize qua `/mcp` khi cần).
5. Khi Claude đưa kế hoạch (bước B0), đọc và trả lời "ok".

---

## Phần B — Hướng dẫn cho Claude

You are setting up this machine so Claude Code here behaves exactly like my main account. Match it; don't add instructions it doesn't have.

### B0. Ground rules
- First list your plan: what you'll create, what already exists and you'll skip (one line each). **Wait for my "ok" before writing anything.**
- Never copy login tokens. Back up any config file before editing (`<file>.bak`). Merge into existing config; don't overwrite unrelated keys.
- Don't install anything that already exists (compare name + version; report if the source is newer).
- Don't download installers from unknown sources; if a prerequisite is missing, tell me.
- Never print secrets (tokens, API keys, headers) in chat.

### B1. Global instructions — `~/.claude/CLAUDE.md`
The main account's `CLAUDE.md` holds **only the graphify section**, written by `graphify claude install` (B2). Nothing else: working style, safety, git and the coding ladder come from Claude Code itself and from ponytail (loaded every session by its hook). Don't add other rules.

### B2. Plugins & skills
**Do NOT install** Anthropic built-in skills (`anthropic-skills:*`) or claude.ai-synced skills (`~/.claude/skills/synced/`) — they come with the account.

Marketplaces (`claude plugin marketplace add …`):
- `DietrichGebert/ponytail`, `obra/superpowers-marketplace`, `hellosverre/claude-skins` (creates `hellosverre-mods`), `miyxotkem-mods/claude-agy-delegate`, `anthropics/claude-plugins-official`
- `johnnyvizz/claude-kit` — add only, enable nothing
- directory marketplace `local-mods` → `~/.claude/local-mods` (if `~/.claude/local-mods/token-rings` is missing: `git clone https://github.com/miyxotkem-mods/token-rings.git` into it)

Enable (`claude plugin install …`, scope user):
`ponytail@ponytail`, `superpowers@superpowers-marketplace`, `playwright@anthropic-plugin-directory`, `skins@hellosverre-mods`, `theme-examples@claude-plugins-official`, `agy-delegate@agy-delegate` (needs `agy` + `gemini` in PATH), `token-rings@local-mods`.

Gemini CLI (for agy-delegate's Gemini workers; skip if `gemini` isn't installed): `gemini extensions install https://github.com/DietrichGebert/ponytail --consent` — loads ponytail's rules in every Gemini CLI session. Check with `gemini extensions list` (ponytail, enabled, context file `AGENTS.md`). Don't create `~/.gemini/GEMINI.md`; the extension replaces it.

Skills:
| Item | Install |
|---|---|
| **graphify** | `pip install graphifyy`, then `graphify claude install` (writes the CLAUDE.md section + PreToolUse hooks). Use the real exe path (`where graphify`; if missing, `python -m pip show -f graphifyy` → `Scripts\`). |
| **impeccable** v4.8+ | github `pbakaus/impeccable` installer for Claude: `~/.claude/skills/impeccable/` + agents `impeccable-asset-producer`, `-documenter`, `-finish-reviewer`, `-manual-edit-applier` in `~/.claude/agents/`. |

### B3. MCP
- claude.ai connectors: from Phần A, nothing to configure here.
- Cloudflare: `claude mcp add --transport http --scope user cloudflare https://mcp.cloudflare.com/mcp`, then I sign in via `/mcp`.
- Playwright: comes with the `playwright` plugin (`npx @playwright/mcp@latest`).

### B4. Settings & hooks
- `~/.claude/settings.json` (merge): `"model": "opus"`, `"theme": "dark"`, `"autoUpdatesChannel": "latest"`, `"agentPushNotifEnabled": true`, `"switchModelsOnFlag": false`, `"attribution": {"commit": "", "pr": "", "sessionUrl": false}`, `"modelSettings": {"claude-opus-5-5": {"autoCompactWindow": "auto"}}`, `"permissions": {"allow": ["mcp__ccd_pr__unbind_pr"]}`, `"pluginConfigs": {"ponytail@ponytail": {"options": {"ledger": true, "sendNames": true}}}`.
- Don't add a `statusLine` of your own (token-rings shows above the prompt). If Orca is installed it writes its own `statusLine` and hooks into `settings.json` — leave those.
- Hooks (every one fails open, short timeout):

| Hook | File | Event → matcher | Command |
|---|---|---|---|
| graphify guard | `settings.json` | PreToolUse → `Bash\|Grep` | `<graphify.exe> hook-guard search` (timeout 10) |
| graphify guard | `settings.json` | PreToolUse → `Read\|Glob` | `<graphify.exe> hook-guard read` (timeout 10) |
| impeccable detector | `settings.local.json` | SessionStart (5s) · PostToolUse `Edit\|Write` (5s) · Stop (30s) | `~/.claude/skills/impeccable/scripts/impeccable hook`, skipped if the file doesn't exist. Usually written by impeccable's installer — prefer that. |
| Orca | — | many | **Skip.** Orca installs its own. |

- Look: `/skin noir` (global), `/skin band off`, `/ponytail band off`. If you can't run slash commands, tell me to type them.

---

## Phần C — Verify & report
Report as a table: item | status (done / already existed / skipped + why) | what I must do by hand (connector sign-ins, slash commands, app toggles). Then check: `claude plugin list`, `claude mcp list`, settings JSON valid, `~/.claude/CLAUDE.md` has only the graphify section, list skills and agents.

## Phụ lục — Phiên bản tham chiếu (tài khoản chính)

| Thành phần | Phiên bản |
|---|---|
| Claude Code | 2.1.340 |
| ponytail / superpowers | 5.3.3 / 7.0.2 |
| skins / theme-examples | 0.5.16 / 0.6.0 |
| agy-delegate / token-rings | 2.4.0 / 0.6.1 |
| impeccable / graphifyy | 4.8.0 / 0.9.121 |
| agy / gemini CLI | 1.5.29 / 0.64.0 |
| ponytail Gemini CLI extension | 5.3.3 |
| Git / Node / Python | 2.50.0 / 22.17.1 / 3.12.10 |

Cách cập nhật file này: khi đổi cấu hình trên tài khoản chính, nhờ Claude "đọc cấu hình hiện tại và cập nhật claude/agent-setup.md trong repo claude-parity" — chỉ sửa phần thay đổi, giữ cấu trúc A–C, rồi commit và push.
