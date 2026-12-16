#!/usr/bin/env bash
# farbwaehler.sh [hex|rgb|verlauf]: Farbe aufnehmen und kopieren, letzte 10 merken.
. "$(dirname "$(realpath "$0")")/lib.sh"
history="$DATA/farben"

case "${1:-hex}" in
    hex|rgb)
        need hyprpicker wl-copy
        color=$(hyprpicker -f "${1:-hex}")
        [ -n "$color" ] || exit 0
        [ "$1" = rgb ] && color="rgb(${color// /, })"
        wl-copy -- "$color"
        { echo "$color"; grep -vxF -- "$color" "$history" 2>/dev/null; } | head -n10 > "$history.tmp"
        mv "$history.tmp" "$history"
        notify "Kopiert: $color"
        ;;
    verlauf)
        tui verlauf
        need fzf wl-copy
        color=$(fzf --prompt='Farbe > ' < "$history") && copy "$color"
        ;;
    *) echo "Aufruf: $0 [hex|rgb|verlauf]"; exit 1 ;;
esac
