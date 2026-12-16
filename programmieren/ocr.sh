#!/usr/bin/env bash
# Bildschirmbereich wählen, Text erkennen und kopieren.
. "$(dirname "$(realpath "$0")")/lib.sh"
need grim slurp tesseract wl-copy

area=$(slurp) || exit 0
text=$(grim -g "$area" - | tesseract stdin stdout -l "${OCR_LANG:-deu+eng}" 2>/dev/null)
[ -n "$text" ] || { notify "Kein Text erkannt"; exit 1; }
wl-copy -- "$text"
notify "Kopiert:
$text"
