#!/usr/bin/env bash
# Snippet suchen, kopieren und (mit wtype) ins vorherige Fenster tippen.
# Format der Datei: eine Zeile je Snippet, "Name | Text"
. "$(dirname "$(realpath "$0")")/lib.sh"
file="$HOME/.config/hypr-dev/snippets.txt"
if [ ! -f "$file" ]; then
    mkdir -p "$(dirname "$file")"
    cat > "$file" << 'EOF'
Git: Log als Graph | git log --oneline --graph --all
Git: letzten Commit ändern | git commit --amend --no-edit
Docker: alles anzeigen | docker ps -a
Ports anzeigen | ss -ltnp
EOF
fi

tui
need fzf wl-copy

line=$(fzf --prompt='Snippet > ' < "$file") || exit 0
text=${line#* | }
copy "$text"
# Nur beim Start per Keybind tippen: das Menüfenster schließt sich vorher
if [ -n "$HYPR_DEV_WINDOW" ] && command -v wtype > /dev/null; then
    setsid -f sh -c 'sleep 0.4; wtype -- "$1"' _ "$text"
else
    echo "Kopiert: $text"
fi
