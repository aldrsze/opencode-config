# Copies this repo's OpenCode config into ~/.config/opencode.
# Anything it replaces is copied to <name>.bak first.
$ErrorActionPreference = "Stop"

$scripts = Split-Path -Parent $MyInvocation.MyCommand.Path
$repo = Split-Path -Parent $scripts
$target = "$env:USERPROFILE\.config\opencode"

function Backup-Item {
    param([string]$Target)

    if (Test-Path $Target) {
        # Replace the old backup so they don't pile up.
        if (Test-Path "$Target.bak") {
            Remove-Item "$Target.bak" -Recurse -Force
        }
        Copy-Item $Target "$Target.bak" -Recurse -Force
        Write-Host "backed up $Target -> $Target.bak"
    }
}

function Install-File {
    param([string]$Source, [string]$Target)

    Backup-Item $Target
    New-Item -ItemType Directory -Path (Split-Path -Parent $Target) -Force | Out-Null
    Copy-Item $Source $Target -Force
    Write-Host "installed $Target"
}

function Install-Skills {
    param([string]$Source, [string]$Target)

    Backup-Item $Target
    New-Item -ItemType Directory -Path $Target -Force | Out-Null
    # Copy the contents, not the folder itself, so the path stays <target>/<skill>.
    Copy-Item "$Source\*" $Target -Recurse -Force
    Write-Host "installed $Target"
}

Install-File "$repo\AGENTS.md" "$target\AGENTS.md"
Install-File "$repo\opencode.jsonc" "$target\opencode.jsonc"
Install-File "$repo\cli.json" "$target\cli.json"
Install-Skills "$repo\skills" "$target\skills"

Write-Host "done"
