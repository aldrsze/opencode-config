# Downloads and installs my OpenCode config into ~/.config/opencode.
# Anything it replaces is moved to <name>.bak first.
$ErrorActionPreference = "Stop"

$tmp = Join-Path $env:TEMP "opencode-config-install"
$zip = Join-Path $tmp "main.zip"
if (Test-Path $tmp) {
    Remove-Item $tmp -Recurse -Force
}
New-Item -ItemType Directory -Path $tmp | Out-Null

try {
    Invoke-WebRequest -Uri "https://github.com/aldrsze/opencode-config/archive/refs/heads/main.zip" -OutFile $zip
    Expand-Archive -Path $zip -DestinationPath $tmp -Force
    $repo = Join-Path $tmp "opencode-config-main"
    $config = "$env:USERPROFILE\.config\opencode"

    function Install-Item {
        param([string]$Source, [string]$Target)

        if (Test-Path $Target) {
            if (Test-Path "$Target.bak") {
                Remove-Item "$Target.bak" -Recurse -Force
            }
            Move-Item $Target "$Target.bak" -Force
            Write-Host "backed up $Target -> $Target.bak"
        }

        $parent = Split-Path -Parent $Target
        if (-not (Test-Path $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }

        Copy-Item $Source $Target -Recurse -Force
        Write-Host "installed $Target"
    }

    New-Item -ItemType Directory -Path $config -Force | Out-Null

    Install-Item "$repo\AGENTS.md" "$config\AGENTS.md"
    Install-Item "$repo\opencode.jsonc" "$config\opencode.jsonc"
    Install-Item "$repo\cli.json" "$config\cli.json"
    Install-Item "$repo\skills" "$config\skills"

    Write-Host "done"
}
finally {
    if (Test-Path $tmp) {
        Remove-Item $tmp -Recurse -Force
    }
}
