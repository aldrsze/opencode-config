#!/usr/bin/env bash
# Downloads and installs my OpenCode config into ~/.config/opencode.
set -euo pipefail

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

curl -fsSL "https://github.com/aldrsze/opencode-config/archive/refs/heads/main.tar.gz" | tar -xz -C "$tmp"
repo="$tmp/opencode-config-main"
config="$HOME/.config/opencode"

install_item() {
    local src="$1"
    local target="$2"

    if [ -e "$target" ] || [ -L "$target" ]; then
        rm -rf "$target.bak"
        mv "$target" "$target.bak"
        echo "backed up $target -> $target.bak"
    fi

    mkdir -p "$(dirname "$target")"
    cp -r "$src" "$target"
    echo "installed $target"
}

mkdir -p "$config"

install_item "$repo/AGENTS.md" "$config/AGENTS.md"
install_item "$repo/opencode.jsonc" "$config/opencode.jsonc"
install_item "$repo/cli.json" "$config/cli.json"
install_item "$repo/skills" "$config/skills"

echo "done"
