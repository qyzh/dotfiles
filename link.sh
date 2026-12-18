#!/usr/bin/env bash
# Symlink config/<app> to ~/.config/<app>.
# Usage:
#   ./link.sh                 link every tracked app in config/
#   ./link.sh nvim tmux       link the named apps
#   ./link.sh unlink [app..]  remove links that point into this repo (repo files stay)
# A real file or dir already at the target is moved to <target>.bak-<timestamp>.
set -euo pipefail
repo="$(cd "$(dirname "$0")" && pwd)"
dest="${XDG_CONFIG_HOME:-$HOME/.config}"

# These dirs also hold runtime state (logs, sessions, plugins, .env),
# so link their tracked files one by one instead of the whole dir.
per_file=" herdr hypr "

link() {
    local src=$1 dst=$2
    if [ -L "$dst" ]; then
        [ "$(readlink "$dst")" = "$src" ] && return 0
        rm "$dst"
    elif [ -e "$dst" ]; then
        mv "$dst" "$dst.bak-$(date +%Y%m%d%H%M%S)"
        echo "backup  $dst.bak-*"
    fi
    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "linked  $dst"
}

unlink_one() {
    local dst=$1
    if [ -L "$dst" ] && [[ "$(readlink "$dst")" == "$repo/"* ]]; then
        rm "$dst"
        echo "removed $dst"
    fi
}

targets() {
    local app=$1
    if [[ "$per_file" == *" $app "* ]]; then
        git -C "$repo" ls-files "config/$app"
    else
        echo "config/$app"
    fi
}

action=link
if [ "${1:-}" = "unlink" ]; then
    action=unlink
    shift
fi
if [ $# -eq 0 ]; then
    mapfile -t apps < <(
        git -C "$repo" ls-files config | cut -d/ -f2 | sort -u |
            while read -r app; do
                [ -d "$repo/config/$app" ] && echo "$app"
            done
    )
    set -- "${apps[@]}"
fi

for app in "$@"; do
    [ -d "$repo/config/$app" ] || { echo "no such app: config/$app" >&2; exit 1; }
    while read -r rel; do
        dst="$dest/${rel#config/}"
        if [ "$action" = link ]; then link "$repo/$rel" "$dst"; else unlink_one "$dst"; fi
    done < <(targets "$app")
done
