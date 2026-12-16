#!/usr/bin/env bash
# Präsentationsmodus an/aus: größere Schrift (GTK), keine Benachrichtigungen, kein Idle.
. "$(dirname "$(realpath "$0")")/lib.sh"
need gsettings systemd-inhibit
state="$STATE/praesentation"
key="org.gnome.desktop.interface text-scaling-factor"

if [ -f "$state" ]; then
    read -r pid scale < "$state"
    kill -- "-$pid" 2> /dev/null
    gsettings set $key "$scale"
    dnd off
    rm "$state"
    notify "Präsentationsmodus aus"
else
    scale=$(gsettings get $key)
    gsettings set $key "${SCALE:-1.3}"
    setsid systemd-inhibit --what=idle --why=Praesentation sleep infinity > /dev/null 2>&1 &
    echo "$! $scale" > "$state"
    notify "Präsentationsmodus an"
    sleep 1
    dnd on
fi
