# Gemeinsame Hilfsfunktionen. Wird von den Scripts eingebunden, nicht direkt starten.

SELF="$(realpath "$0")"
STATE="${XDG_RUNTIME_DIR:-/tmp}/hypr-dev"
DATA="${XDG_DATA_HOME:-$HOME/.local/share}/hypr-dev"
PROJECTS="${PROJECTS_DIR:-$HOME/Projects}"
mkdir -p "$STATE" "$DATA"

notify() {
    echo "$*" >&2
    notify-send "HyprScripts" "$*" 2>/dev/null
}

need() {
    local c
    for c in "$@"; do
        command -v "$c" > /dev/null || { notify "Programm fehlt: $c"; exit 1; }
    done
}

# Ohne Terminal (z. B. per Keybind) in einem schwebenden kitty neu starten
tui() {
    [ -t 0 ] && [ -t 1 ] || exec kitty --class hypr-dev -e env HYPR_DEV_WINDOW=1 "$SELF" "$@"
}

# Kopieren, ohne dass der Inhalt beim Schließen des Terminals verloren geht
copy() { printf %s "$1" | setsid -f wl-copy; }

pause() { read -rsn1 -p "Taste drücken zum Schließen…"; }

# Text als Lua-String
q() { jq -cn --arg s "$1" '$s'; }

dispatch() { hyprctl dispatch "$1" > /dev/null; }

addresses() { hyprctl clients -j | jq -r '.[].address'; }

# spawn_window BEFEHL: startet ihn und gibt die Adresse des neuen Fensters aus.
# Funktioniert auch bei Programmen, die an eine laufende Instanz übergeben (Browser, VS Code).
spawn_window() {
    local before new
    before=$(addresses)
    dispatch "hl.dsp.exec_cmd($(q "$1"))"
    for _ in {1..50}; do
        sleep 0.2
        new=$(addresses | grep -vxF -f <(echo "$before") | head -n1)
        [ -n "$new" ] && { echo "$new"; return 0; }
    done
    return 1
}

# spawn_on WORKSPACE BEFEHL
spawn_on() {
    local addr
    addr=$(spawn_window "$2") || { notify "Kein Fenster erschienen: $2"; return 1; }
    dispatch "hl.dsp.window.move({ workspace = $(q "$1"), follow = false, window = \"address:$addr\" })"
}

# dnd on|off: Benachrichtigungen pausieren (dunst, swaync oder mako)
dnd() {
    if pgrep -x dunst > /dev/null; then
        dunstctl set-paused "$([ "$1" = on ] && echo true || echo false)"
    elif pgrep -x swaync > /dev/null; then
        swaync-client "$([ "$1" = on ] && echo --dnd-on || echo --dnd-off)" > /dev/null
    elif pgrep -x mako > /dev/null; then
        makoctl mode "$([ "$1" = on ] && echo -a || echo -r)" do-not-disturb > /dev/null
    fi
}
