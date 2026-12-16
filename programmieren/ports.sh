#!/usr/bin/env bash
# Lauschende Ports mit Prozess anzeigen und den gewählten beenden.
. "$(dirname "$(realpath "$0")")/lib.sh"
tui
need ss fzf

line=$(ss -ltnpH |
    awk '{ proc = "(fremder Prozess)"; pid = "-"
           if (match($0, /\(\("[^"]+",pid=[0-9]+/)) {
               s = substr($0, RSTART + 3, RLENGTH - 3); split(s, a, "\",pid="); proc = a[1]; pid = a[2] }
           printf "%-24s %-20s %s\n", $4, proc, pid }' |
    fzf --prompt='Port > ' --header='Adresse                  Prozess              PID   (Enter = beenden)') || exit 0

pid=${line##* }
[ "$pid" != - ] || { echo "Prozess gehört einem anderen Benutzer."; pause; exit 1; }
read -rp "PID $pid beenden? [j/N] " answer
if [[ $answer =~ ^[jJyY] ]]; then
    kill "$pid" && echo "Signal gesendet."
    pause
fi
