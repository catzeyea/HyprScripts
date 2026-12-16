#!/usr/bin/env bash
# Config neu laden und Fehler melden. Mit "watch" nach jeder Änderung.
. "$(dirname "$(realpath "$0")")/lib.sh"
need hyprctl jq

check() {
    local errors
    hyprctl reload > /dev/null
    sleep 0.5
    errors=$(hyprctl configerrors -j | jq -r '.[] | select(. != "")')
    if [ -n "$errors" ]; then
        notify "Config-Fehler:
$errors"
    else
        notify "Config OK"
    fi
}

check
if [ "$1" = watch ]; then
    need inotifywait
    while inotifywait -qq -r -e close_write,moved_to "$HOME/.config/hypr"; do
        check
    done
fi
