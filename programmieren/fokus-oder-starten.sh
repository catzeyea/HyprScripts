#!/usr/bin/env bash
# fokus-oder-starten.sh KLASSE-REGEX BEFEHL: zum Fenster springen, sonst starten.
. "$(dirname "$(realpath "$0")")/lib.sh"
need hyprctl jq
[ $# -ge 2 ] || { echo "Aufruf: $0 KLASSE-REGEX BEFEHL"; exit 1; }

class="$1"; shift
addr=$(hyprctl clients -j |
    jq -r --arg c "$class" '[.[] | select(.class | test($c; "i"))] | sort_by(.focusHistoryID)[0].address // empty')
if [ -n "$addr" ]; then
    dispatch "hl.dsp.focus({ window = \"address:$addr\" })"
else
    dispatch "hl.dsp.exec_cmd($(q "$*"))"
fi
