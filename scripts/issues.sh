#!/usr/bin/env bash
# Keeps one open issue for each pack that failed at night, and closes it when the pack is good again: issues.sh <folder>.
# A pack without a result failed too: its machine ran out of time or broke. "unknown" means that a registry gave no images.
# The folder comes from jobs that ran packs, so only names of packs here and the words good and bad are taken from it.
# DRY=1 prints what would be done.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
results="$1"
repo="${GITHUB_REPOSITORY:-popcan-app/community}"
run="https://github.com/$repo/actions/runs/${GITHUB_RUN_ID:-0}"
do_() { if [ -n "${DRY:-}" ]; then echo "$*"; else gh "$@"; fi; }

if [ -n "${DRY:-}" ]; then
  open="${OPEN:-}"
else
  gh label create night --repo "$repo" --description "A pack that failed at night" --color B60205 --force
  open="$(gh issue list --repo "$repo" --label night --author 'app/github-actions' --state open --limit 500 --json number,title --jq '.[] | "\(.number)\t\(.title)"')"
fi

[ -n "$(find "$results" -type f -name '*.pack.*' 2>/dev/null | head -n 1)" ] ||
  { echo "issues: the night has no results at all, see $run" >&2; exit 1; }

for dir in packs/*/; do
  id="$(basename "$dir")"
  [[ $id =~ ^[a-z0-9][a-z0-9-]{0,63}$ ]] || continue
  good=0 bad=()
  kinds=(pack)
  [ ! -d "packs/$id/files/server/$id" ] || kinds=(pack server)
  for kind in "${kinds[@]}"; do
    for machine in ubuntu-24.04 ubuntu-24.04-arm; do
      file="$(find "$results" -type f -name "$id.$kind.$machine" | head -n 1)"
      [ -n "$file" ] || { bad+=("$kind on $machine gave no result"); continue; }
      case "$(head -c 8 "$file" | tr -d '\n')" in
        good) good=$((good + 1)) ;;
        bad) bad+=("$kind on $machine") ;;
      esac
    done
  done
  want=$((2 * ${#kinds[@]}))
  title="$id fails at night"
  number="$(awk -F '\t' -v title="$title" '$2 == title { print $1; exit }' <<<"$open")"
  if [ "${#bad[@]}" -gt 0 ]; then
    [ -z "$number" ] || continue
    body="The nightly check of \`packs/$id\` failed: $(printf '%s, ' "${bad[@]}" | sed 's/, $//').

$run

Anybody may mend it. This issue closes by itself after a night in which the pack passes."
    do_ issue create --repo "$repo" --label night --title "$title" --body "$body"
  elif [ -n "$number" ] && [ "$good" -eq "$want" ]; then
    do_ issue close "$number" --repo "$repo" --comment "It passes again: $run"
  fi
done
