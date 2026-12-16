#!/usr/bin/env bash
# Alle aktiven Shortcuts durchsuchbar anzeigen.
. "$(dirname "$(realpath "$0")")/lib.sh"
tui
need hyprctl jq fzf

hyprctl binds -j | jq -r '
    def has($bit): (.modmask / $bit | floor) % 2 == 1;
    .[] |
    ([ (select(has(64)) | "SUPER"), (select(has(4)) | "CTRL"),
       (select(has(8)) | "ALT"), (select(has(1)) | "SHIFT") ]) as $mods |
    (($mods + [if .key != "" then .key else "code:\(.keycode)" end]) | join(" + ")) as $combo |
    (if (.description // "") != "" then .description else "\(.dispatcher) \(.arg)" end) as $what |
    "\($combo)\t\($what)"' |
    column -t -s $'\t' | fzf --prompt='Keybind > ' > /dev/null
