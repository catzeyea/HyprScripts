#!/usr/bin/env bash
# Uncommittete und nicht gepushte Änderungen aller Projekte.
. "$(dirname "$(realpath "$0")")/lib.sh"
tui
need git

echo "Repos in $PROJECTS:"
found=0
while read -r gitdir; do
    repo=$(dirname "$gitdir")
    changed=$(git -C "$repo" status --porcelain 2>/dev/null | wc -l)
    unpushed=$(git -C "$repo" log --branches --not --remotes --oneline 2>/dev/null | wc -l)
    if (( changed || unpushed )); then
        printf '  %-40s %3d geändert  %3d nicht gepusht\n' "${repo#"$PROJECTS"/}" "$changed" "$unpushed"
        found=1
    fi
done < <(find "$PROJECTS" -maxdepth 3 -name .git 2>/dev/null | sort)
(( found )) || echo "  Alles committet und gepusht."
pause
