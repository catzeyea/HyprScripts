#!/usr/bin/env bash
# dev-server.sh [status|open]: laufende lokale Server (Waybar-Modul).
. "$(dirname "$(realpath "$0")")/lib.sh"
need ss jq
procs="${DEV_SERVER_PROCS:-node|next-server|vite|deno|bun|python[0-9.]*|ruby|php|java|hugo}"

# Zeilen: "PORT PROZESS"
servers() {
    ss -ltnpH | awk -v re="^($procs)" '
        match($0, /\(\("[^"]+"/) {
            name = substr($0, RSTART + 3, RLENGTH - 4)
            n = split($4, a, ":")
            if (name ~ re) print a[n], name
        }' | sort -un
}

case "${1:-status}" in
    status)
        list=$(servers)
        if [ -z "$list" ]; then
            echo '{"text": "", "tooltip": ""}'
        else
            jq -cn --arg t "󰒋 $(wc -l <<< "$list")" --arg tt "$list" '{text: $t, tooltip: $tt}'
        fi
        ;;
    open)
        list=$(servers)
        [ -n "$list" ] || { notify "Kein lokaler Server gefunden"; exit 0; }
        if [ "$(wc -l <<< "$list")" -gt 1 ]; then
            tui open
            need fzf
            list=$(fzf --prompt='Server > ' <<< "$list") || exit 0
            # über Hyprland starten, damit der Browser das Menüfenster überlebt
            dispatch "hl.dsp.exec_cmd($(q "xdg-open http://localhost:${list%% *}"))"
        else
            xdg-open "http://localhost:${list%% *}"
        fi
        ;;
    *) echo "Aufruf: $0 [status|open]"; exit 1 ;;
esac
