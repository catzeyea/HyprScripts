#!/usr/bin/env bash
# Inhalt der Zwischenablage lokal umwandeln; das Ergebnis wird wieder kopiert.
. "$(dirname "$(realpath "$0")")/lib.sh"
tui
need fzf jq wl-copy wl-paste

input=$(wl-paste -n)
action=$(printf '%s\n' "JSON formatieren" "JSON minimieren" "Base64 kodieren" "Base64 dekodieren" \
    "URL kodieren" "URL dekodieren" "JWT anzeigen" "Zeitstempel umrechnen" | fzf --prompt='Aktion > ') || exit 0

b64url() {
    local s
    s=$(tr '_-' '/+' <<< "$1")
    while (( ${#s} % 4 )); do s+="="; done
    base64 -d <<< "$s"
}

convert() {
    case "$action" in
        "JSON formatieren")  jq . <<< "$input" ;;
        "JSON minimieren")   jq -c . <<< "$input" ;;
        "Base64 kodieren")   printf %s "$input" | base64 -w0 ;;
        "Base64 dekodieren") base64 -d <<< "$input" ;;
        "URL kodieren")      jq -rn --arg s "$input" '$s | @uri' ;;
        "URL dekodieren")    local s=${input//\\/\\\\}; printf '%b' "${s//%/\\x}" ;;
        "JWT anzeigen")
            local header payload
            IFS=. read -r header payload _ <<< "$input"
            b64url "$header" | jq . && b64url "$payload" | jq . ;;
        "Zeitstempel umrechnen")
            if [[ $input =~ ^[0-9]{13}$ ]]; then date -d "@${input:0:10}" '+%F %T %Z'
            elif [[ $input =~ ^[0-9]+$ ]]; then date -d "@$input" '+%F %T %Z'
            else date -d "$input" +%s; fi ;;
    esac
}

if result=$(convert 2>&1); then
    copy "$result"
    printf '%s\n\n(kopiert)\n' "$result"
else
    printf 'Fehler:\n%s\n' "$result"
fi
pause
