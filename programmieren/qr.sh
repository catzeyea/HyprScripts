#!/usr/bin/env bash
# QR-Code aus einem Bildschirmbereich lesen und Inhalt kopieren.
. "$(dirname "$(realpath "$0")")/lib.sh"
need grim slurp zbarimg wl-copy

area=$(slurp) || exit 0
text=$(grim -g "$area" - | zbarimg -q --raw - 2>/dev/null)
[ -n "$text" ] || { notify "Kein QR-Code gefunden"; exit 1; }
wl-copy -- "$text"
notify "Kopiert: $text"
