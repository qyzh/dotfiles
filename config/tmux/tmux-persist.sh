#!/usr/bin/env bash
# Dump and restore tmux sessions, windows, pane paths.
# Usage:
#   tmux-persist.sh dump    [statefile]
#   tmux-persist.sh restore [statefile]
# Default state file: ~/.local/state/tmux-persist/state.txt
set -euo pipefail

cmd="${1:-dump}"
state="${2:-$HOME/.local/state/tmux-persist/state.txt}"

dump() {
  mkdir -p "$(dirname "$state")"
  {
    echo "## sessions"
    tmux list-sessions -F '#{session_name}' 2>/dev/null || true
    echo "## windows"
    tmux list-windows -a -F '#{session_name}	#{window_index}	#{window_name}	#{window_layout}' 2>/dev/null || true
    echo "## panes"
    tmux list-panes -a -F '#{session_name}	#{window_index}	#{pane_index}	#{pane_current_path}	#{pane_current_command}' 2>/dev/null || true
  } > "$state"
  echo "dumped $state"
}

restore() {
  [ -f "$state" ] || { echo "no state file: $state" >&2; exit 1; }
  section=""
  declare -A win_seen=() created=()
  while IFS=$'\t' read -r sess win idx path cmd; do
    case "$sess" in
      '## sessions') section=sessions; continue ;;
      '## windows') section=windows; continue ;;
      '## panes') section=panes; continue ;;
    esac
    [ "$section" = "panes" ] || continue
    wkey="$sess:$win"
    if [ -z "${win_seen[$wkey]:-}" ]; then
      win_seen[$wkey]=1
      if ! tmux has-session -t "$sess" 2>/dev/null; then
        tmux new-session -d -s "$sess" -c "$path" 2>/dev/null || tmux new-session -d -s "$sess"
        created[$wkey]=1
        echo "session $sess window $win $path"
      elif [ "$win" != "1" ]; then
        current="$(tmux list-windows -t "$sess" -F '#{window_index}' 2>/dev/null | grep -xc "$win" || true)"
        if [ "$current" = "0" ]; then
          tmux new-window -t "$sess:$win" -c "$path" 2>/dev/null || tmux new-window -t "$sess" -c "$path" || true
          created[$wkey]=1
          echo "window $sess:$win $path"
        fi
      fi
    elif [ -n "${created[$wkey]:-}" ]; then
      tmux split-window -t "$sess:$win" -c "$path" 2>/dev/null || tmux split-window -t "$sess" -c "$path" || true
      echo "split $sess:$win $path"
    fi
  done < "$state"
  echo "restore done from $state"
}

case "$cmd" in
  dump) dump ;;
  restore) restore ;;
  *) echo "usage: $0 dump|restore [statefile]" >&2; exit 2 ;;
esac
