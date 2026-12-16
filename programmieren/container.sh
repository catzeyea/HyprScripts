#!/usr/bin/env bash
# Docker-/Podman-Container starten, stoppen und Logs ansehen.
. "$(dirname "$(realpath "$0")")/lib.sh"
tui
need fzf
engine=$(command -v docker || command -v podman) || { notify "Weder docker noch podman gefunden"; exit 1; }

list=$("$engine" ps -a --format '{{.Names}}\t{{.Status}}\t{{.Image}}') || { pause; exit 1; }
[ -n "$list" ] || { echo "Keine Container."; pause; exit 0; }

name=$(fzf --prompt='Container > ' <<< "$list" | cut -f1)
[ -n "$name" ] || exit 0
action=$(printf '%s\n' logs start stop restart shell | fzf --prompt="$name > ") || exit 0

case "$action" in
    logs)  "$engine" logs --tail 200 -f "$name" ;;   # Ende mit Ctrl-C
    shell) "$engine" exec -it "$name" sh ;;
    *)     "$engine" "$action" "$name"; pause ;;
esac
