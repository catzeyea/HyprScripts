#!/usr/bin/env bash
# ci-pr.sh [status|open] [BESITZER/REPO]: letzte Pipeline und offene Reviews (Waybar-Modul).
. "$(dirname "$(realpath "$0")")/lib.sh"
need gh jq
repo="${2:-$CI_REPO}"

case "${1:-status}" in
    status)
        reviews=$(gh search prs --review-requested=@me --state=open --json url --jq length) || reviews="?"
        ci=""
        if [ -n "$repo" ]; then
            ci=$(gh run list -R "$repo" -L1 --json status,conclusion \
                --jq '.[0] | if .status != "completed" then "läuft" else .conclusion end')
        fi
        jq -cn --arg r "$reviews" --arg ci "$ci" --arg repo "$repo" '{
            text: ("PR \($r)" +if $ci != "" then "  CI: \($ci)" else "" end),
            tooltip: ("Offene Reviews: \($r)" + if $ci != "" then "\n\($repo): \($ci)" else "" end)}'
        ;;
    open)
        if [ -n "$repo" ]; then
            xdg-open "https://github.com/$repo/actions"
        else
            xdg-open "https://github.com/pulls/review-requested"
        fi
        ;;
    *) echo "Aufruf: $0 [status|open] [BESITZER/REPO]"; exit 1 ;;
esac
