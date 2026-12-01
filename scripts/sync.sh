#!/usr/bin/env bash
# Copies this repo's OpenCode config into ~/.config/opencode.
# Anything it replaces is copied to <name>.bak first.
set -eu

scripts="$(cd "$(dirname "$0")" && pwd)"
repo="$(dirname "$scripts")"
target="$HOME/.config/opencode"

backup() {
    local dest="$1"

    if [ -e "$dest" ]; then
        # Replace the old backup so they don't pile up.
        rm -rf "$dest.bak"
        cp -r "$dest" "$dest.bak"
        echo "backed up $dest -> $dest.bak"
    fi
}

install_file() {
    local src="$1"
    local dest="$2"

    backup "$dest"
    mkdir -p "$(dirname "$dest")"
    cp "$src" "$dest"
    echo "installed $dest"
}

install_skills() {
    local src="$1"
    local dest="$2"

    backup "$dest"
    mkdir -p "$dest"
    # Copy the contents, not the folder itself, so the path stays <dest>/<skill>.
    cp -r "$src"/. "$dest"/
    echo "installed $dest"
}

install_file "$repo/AGENTS.md" "$target/AGENTS.md"
install_file "$repo/opencode.jsonc" "$target/opencode.jsonc"
install_file "$repo/cli.json" "$target/cli.json"
install_skills "$repo/skills" "$target/skills"

echo "done"
