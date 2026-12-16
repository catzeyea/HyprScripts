#!/usr/bin/env bash
# Projekt wählen: Editor auf Workspace 1, Terminal auf 2, Browser auf 3.
# Die URL kommt aus der Datei .dev-url im Projekt (ohne Datei kein Browser).
. "$(dirname "$(realpath "$0")")/lib.sh"
tui
need hyprctl jq fzf

name=$(find "$PROJECTS" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' 2>/dev/null | sort |
    fzf --prompt='Projekt > ') || exit 0
dir="$PROJECTS/$name"
printf -v qdir %q "$dir"

editor=${CODE_EDITOR:-code}
if command -v "${editor%% *}" > /dev/null; then
    spawn_on 1 "$editor $qdir"
else
    spawn_on 1 "kitty --directory $qdir -e nvim ."
fi
spawn_on 2 "kitty --directory $qdir"

if [ -f "$dir/.dev-url" ]; then
    printf -v url %q "$(head -n1 "$dir/.dev-url")"
    spawn_on 3 "${BROWSER:-firefox} --new-window $url"
fi
dispatch "hl.dsp.focus({ workspace = 1 })"
