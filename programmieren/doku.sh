#!/usr/bin/env bash
# Sprache und Suchbegriff abfragen, Doku oder man-Seite schwebend öffnen.
. "$(dirname "$(realpath "$0")")/lib.sh"
tui
need hyprctl jq fzf

lang=$(printf '%s\n' man python javascript rust go hyprland | fzf --prompt='Doku > ') || exit 0
read -rp "Suchbegriff: " term
[ -n "$term" ] || exit 0
enc=$(jq -rn --arg s "$term" '$s | @uri')
browser="${BROWSER:-firefox} --new-window"

case "$lang" in
    man)
        man -w -- "$term" > /dev/null 2>&1 || { echo "Keine man-Seite für $term"; pause; exit 1; }
        printf -v cmd 'kitty --class doku -e man -- %q' "$term" ;;
    python)     cmd="$browser 'https://docs.python.org/3/search.html?q=$enc'" ;;
    javascript) cmd="$browser 'https://developer.mozilla.org/de/search?q=$enc'" ;;
    rust)       cmd="$browser 'https://doc.rust-lang.org/std/?search=$enc'" ;;
    go)         cmd="$browser 'https://pkg.go.dev/search?q=$enc'" ;;
    hyprland)   cmd="$browser 'https://wiki.hypr.land/?search=$enc'" ;;
esac

addr=$(spawn_window "$cmd") && dispatch "hl.dsp.window.float({ action = \"enable\", window = \"address:$addr\" })"
