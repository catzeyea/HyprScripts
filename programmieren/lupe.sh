#!/usr/bin/env bash
# lupe.sh in|out|reset: stufenweise an der Mausposition zoomen.
. "$(dirname "$(realpath "$0")")/lib.sh"
need hyprctl jq

cur=$(hyprctl getoption cursor:zoom_factor -j | jq -r '.float')
case "$1" in
    in)    new=$(awk -v z="$cur" 'BEGIN { z += 0.5; print (z > 5 ? 5 : z) }') ;;
    out)   new=$(awk -v z="$cur" 'BEGIN { z -= 0.5; print (z < 1 ? 1 : z) }') ;;
    reset) new=1 ;;
    *)     echo "Aufruf: $0 in|out|reset"; exit 1 ;;
esac
hyprctl eval "hl.config({ cursor = { zoom_factor = $new } })" > /dev/null
