# One-shot setup: makes Antigravity behave like Claude Code on this machine.
# Run from the cloned repo:  powershell -ExecutionPolicy Bypass -File .\setup.ps1
$failed = @()

function Install-Plugin($target) {
    Write-Host "== agy plugin install $target"
    agy plugin install $target
    if ($LASTEXITCODE -ne 0) { $script:failed += $target }
}

# This repo: working-style rules, ponytail always-on rule, graphify + impeccable skills, Cloudflare + Playwright MCP.
Install-Plugin $PSScriptRoot
# Same plugins Claude Code uses.
Install-Plugin 'https://github.com/DietrichGebert/ponytail'
Install-Plugin 'superpowers@antigravity-plugins-partners'
# Same connectors Claude has (Canva, Figma, Supabase, Cloudflare, Google).
'canva', 'figma', 'supabase', 'cloudflare' | ForEach-Object { Install-Plugin "$_@antigravity-plugins-partners" }
'gmail', 'gdrive', 'gdocs', 'gcalendar' | ForEach-Object { Install-Plugin "$_@antigravity-plugins-official" }

# graphify skill needs the graphify CLI.
if (-not (Get-Command graphify -ErrorAction SilentlyContinue)) {
    Write-Host '== pip install graphifyy'
    pip install graphifyy
    if ($LASTEXITCODE -ne 0) { $failed += 'pip install graphifyy' }
}

if ($failed) { Write-Host "FAILED: $($failed -join ', ')"; exit 1 }
Write-Host 'Done. Restart Antigravity, then sign in to the connectors when it asks.'
