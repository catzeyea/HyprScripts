#!/usr/bin/env bash
# sitzung.sh speichern|laden [NAME]: offene Programme samt Workspace merken und neu starten.
. "$(dirname "$(realpath "$0")")/lib.sh"
need hyprctl jq
file="$DATA/sitzung-${2:-standard}.tsv"

case "$1" in
    speichern)
        : > "$file"
        hyprctl clients -j |
            jq -r '[.[] | select(.pid > 0 and .class != "hypr-dev" and .class != "scratchpad")]
                   | unique_by(.pid)[] | [.workspace.name, .pid, .class] | @tsv' |
            while IFS=$'\t' read -r ws pid class; do
                if [ "$class" = kitty ]; then
                    # Arbeitsverzeichnis der Shell im Terminal merken
                    child=$(pgrep -P "$pid" | head -n1)
                    dir=$(readlink "/proc/${child:-$pid}/cwd")
                    printf -v cmd 'kitty --directory %q' "$dir"
                else
                    mapfile -d '' -t args < "/proc/$pid/cmdline"
                    [ ${#args[@]} -gt 0 ] || continue
                    printf -v cmd '%q ' "${args[@]}"
                fi
                printf '%s\t%s\n' "$ws" "$cmd"
            done >> "$file"
        notify "Sitzung gespeichert: $(wc -l < "$file") Programme"
        ;;
    laden)
        [ -s "$file" ] || { notify "Keine gespeicherte Sitzung: $file"; exit 1; }
        while IFS=$'\t' read -r ws cmd; do
            spawn_on "$ws" "$cmd"
        done < "$file"
        notify "Sitzung geladen"
        ;;
    *) echo "Aufruf: $0 speichern|laden [NAME]"; exit 1 ;;
esac
