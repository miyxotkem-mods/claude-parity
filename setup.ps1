# Makes Antigravity behave like Claude Code on this machine.
#   powershell -ExecutionPolicy Bypass -File .\setup.ps1 -DryRun   # show the plan, change nothing
#   powershell -ExecutionPolicy Bypass -File .\setup.ps1           # do it
param([switch]$DryRun)

$plugins = @(
    'https://github.com/DietrichGebert/ponytail'   # -> ponytail
    'superpowers@antigravity-plugins-partners'
    'canva@antigravity-plugins-partners'
    'figma@antigravity-plugins-partners'
    'supabase@antigravity-plugins-partners'
    'cloudflare@antigravity-plugins-partners'
    'gmail@antigravity-plugins-official'
    'gdrive@antigravity-plugins-official'
    'gdocs@antigravity-plugins-official'
    'gsheets@antigravity-plugins-official'
    'gslides@antigravity-plugins-official'
    'gcalendar@antigravity-plugins-official'
    'firebase@antigravity-plugins-official'
    'gemini-api@antigravity-plugins-official'
)

$installed = @((agy plugin list --json | ConvertFrom-Json) | ForEach-Object { $_.name })
$failed = @()

function Install-Plugin($target) {
    if ($DryRun) { Write-Host "INSTALL $target"; return }
    Write-Host "== agy plugin install $target"
    agy plugin install $target
    if ($LASTEXITCODE -ne 0) { $script:failed += $target }
}

# This repo is always (re)installed so the newest rules and skills land.
Install-Plugin $PSScriptRoot
foreach ($p in $plugins) {
    $name = ($p -split '[@/]')[0]
    if ($p -like 'https://*') { $name = ($p -split '/')[-1] }
    if ($installed -contains $name) { Write-Host "SKIP    $name (already installed)"; continue }
    Install-Plugin $p
}

# graphify skill needs the graphify CLI.
if (Get-Command graphify -ErrorAction SilentlyContinue) {
    Write-Host 'SKIP    graphify CLI (already installed)'
} elseif ($DryRun) {
    Write-Host 'INSTALL pip install graphifyy'
} else {
    Write-Host '== pip install graphifyy'
    pip install graphifyy
    if ($LASTEXITCODE -ne 0) { $failed += 'pip install graphifyy' }
}

# Gemini CLI gets ponytail's rules from its extension (replaces a hand-made ~/.gemini/GEMINI.md).
if (-not (Get-Command gemini -ErrorAction SilentlyContinue)) {
    Write-Host 'SKIP    ponytail Gemini CLI extension (gemini not installed)'
} elseif (Test-Path (Join-Path $env:USERPROFILE '.gemini\extensions\ponytail')) {
    Write-Host 'SKIP    ponytail Gemini CLI extension (already installed)'
} elseif ($DryRun) {
    Write-Host 'INSTALL gemini extensions install https://github.com/DietrichGebert/ponytail'
} else {
    Write-Host '== gemini extensions install https://github.com/DietrichGebert/ponytail'
    gemini extensions install https://github.com/DietrichGebert/ponytail --consent
    if ($LASTEXITCODE -ne 0) { $failed += 'gemini extension ponytail' }
}

if ($DryRun) { exit 0 }
if ($failed) { Write-Host "FAILED: $($failed -join ', ')"; exit 1 }
Write-Host 'Done. Restart Antigravity, sign in to the connectors, then start a new conversation so the rules load.'
