#!/usr/bin/env bash
# fertig.sh BEFEHL...: meldet das Ende, wenn das Terminal nicht mehr im Fokus ist.
. "$(dirname "$(realpath "$0")")/lib.sh"
need hyprctl jq notify-send
[ $# -gt 0 ] || { echo "Aufruf: $0 BEFEHL..."; exit 1; }

addr=$(hyprctl activewindow -j | jq -r '.address')
start=$SECONDS
"$@"
rc=$?

if [ "$(hyprctl activewindow -j | jq -r '.address')" != "$addr" ]; then
    (
        choice=$(notify-send -A jump="Zum Terminal" \
            "$([ $rc = 0 ] && echo Fertig || echo "Fehlgeschlagen ($rc)")" "$* ($((SECONDS - start)) s)")
        [ "$choice" = jump ] && dispatch "hl.dsp.focus({ window = \"address:$addr\" })"
    ) > /dev/null 2>&1 &
    disown
fi
exit $rc
