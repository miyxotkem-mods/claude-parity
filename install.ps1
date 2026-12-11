# Installs the claude-parity plugin and its skills into Antigravity's config.
# Anything already there is moved to .gemini\parity-backup-<timestamp>\ first, never deleted.
param([string]$Root = $HOME)

$ErrorActionPreference = 'Stop'
$config = Join-Path $Root '.gemini\config'
# Backups live outside config\ so Antigravity doesn't load them as duplicate plugins/skills.
$backup = Join-Path $Root ('.gemini\parity-backup-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))

function Install-Folder($src, $rel) {
    $dest = Join-Path $config $rel
    if (Test-Path $dest) {
        $bak = Join-Path $backup $rel
        New-Item -ItemType Directory -Force (Split-Path $bak) | Out-Null
        Move-Item $dest $bak
        Write-Host "Backed up $dest -> $bak"
    }
    New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
    Copy-Item $src $dest -Recurse
    Write-Host "Installed $dest"
}

Install-Folder (Join-Path $PSScriptRoot 'plugin') 'plugins\claude-parity'
Get-ChildItem (Join-Path $PSScriptRoot 'skills') -Directory | ForEach-Object {
    Install-Folder $_.FullName "skills\$($_.Name)"
}
Write-Host 'Done. Restart Antigravity to load it.'
