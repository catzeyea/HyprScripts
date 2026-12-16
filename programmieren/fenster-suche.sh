#!/usr/bin/env bash
# Offene Fenster durchsuchen und zum gewählten springen.
. "$(dirname "$(realpath "$0")")/lib.sh"
tui
need hyprctl jq fzf

addr=$(hyprctl clients -j |
    jq -r '.[] | select(.class != "hypr-dev") | "\(.address)\t[\(.workspace.name)] \(.class): \(.title)"' |
    fzf --prompt='Fenster > ' --delimiter='\t' --with-nth=2 | cut -f1)
[ -n "$addr" ] && dispatch "hl.dsp.focus({ window = \"address:$addr\" })"
