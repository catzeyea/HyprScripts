#!/usr/bin/env bash
# fokus-timer.sh [toggle|status]: Pomodoro (25/5 Minuten), Waybar-Modul.
. "$(dirname "$(realpath "$0")")/lib.sh"
need jq
state="$STATE/timer"       # "PHASE ENDE"
pidfile="$STATE/timer.pid"

phase() {   # phase NAME MINUTEN
    echo "$1 $(($(date +%s) + $2 * 60))" > "$state"
    sleep "$(($2 * 60))"
}

case "${1:-status}" in
    toggle)
        if [ -f "$pidfile" ]; then
            kill -- "-$(cat "$pidfile")" 2> /dev/null
            rm -f "$pidfile" "$state"
            dnd off
            notify "Fokus-Timer beendet"
        else
            setsid -f "$SELF" _run > /dev/null 2>&1
        fi
        ;;
    _run)
        echo $$ > "$pidfile"
        while true; do
            notify "Fokusphase: ${WORK_MIN:-25} Minuten"
            sleep 2
            dnd on
            phase Fokus "${WORK_MIN:-25}"
            dnd off
            notify "Pause: ${BREAK_MIN:-5} Minuten"
            phase Pause "${BREAK_MIN:-5}"
        done
        ;;
    status)
        if [ -f "$state" ]; then
            read -r name end < "$state"
            left=$((end - $(date +%s)))
            (( left < 0 )) && left=0
            printf -v time '%02d:%02d' $((left / 60)) $((left % 60))
            jq -cn --arg t "$name $time" '{text: $t, tooltip: "Klick: Timer beenden"}'
        else
            jq -cn '{text: "󰔟", tooltip: "Klick: Fokus-Timer starten"}'
        fi
        ;;
    *) echo "Aufruf: $0 [toggle|status]"; exit 1 ;;
esac
