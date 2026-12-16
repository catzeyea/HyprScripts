#!/usr/bin/env bash
# Neues Terminal im Arbeitsverzeichnis des fokussierten Terminals.
. "$(dirname "$(realpath "$0")")/lib.sh"
need hyprctl jq kitty

read -r pid class < <(hyprctl activewindow -j | jq -r '"\(.pid) \(.class)"')
dir="$HOME"
case "$class" in
    kitty|foot|Alacritty|scratchpad)
        child=$(pgrep -P "$pid" | tail -n1)
        [ -n "$child" ] && dir=$(readlink "/proc/$child/cwd")
        ;;
esac
exec kitty --directory "$dir"
