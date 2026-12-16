#!/usr/bin/env bash
# Terminal per Taste über allem ein- und ausblenden.
. "$(dirname "$(realpath "$0")")/lib.sh"
need hyprctl jq kitty

if hyprctl clients -j | jq -e 'any(.[]; .class == "scratchpad")' > /dev/null; then
    dispatch 'hl.dsp.workspace.toggle_special("scratch")'
else
    dispatch 'hl.dsp.exec_cmd("kitty --class scratchpad", { workspace = "special:scratch" })'
fi
