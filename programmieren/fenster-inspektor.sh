#!/usr/bin/env bash
# Klasse und Titel des fokussierten Fensters zeigen und eine Window-Rule kopieren.
. "$(dirname "$(realpath "$0")")/lib.sh"
need hyprctl jq wl-copy

[ -t 1 ] && { echo "In 3 Sekunden wird das fokussierte Fenster gelesen …"; sleep 3; }

win=$(hyprctl activewindow -j)
class=$(jq -r '.class // empty' <<< "$win")
title=$(jq -r '.title // empty' <<< "$win")
[ -n "$class" ] || { notify "Kein Fenster fokussiert"; exit 1; }

regex=$(sed 's/[][\.*^$+?(){}|]/\\&/g' <<< "$class")
rule="hl.window_rule({ match = { class = $(q "^($regex)\$") }, float = true })"
wl-copy -- "$rule"
notify "Klasse: $class
Titel: $title
Kopiert: $rule"
