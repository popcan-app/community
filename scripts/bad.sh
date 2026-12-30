#!/usr/bin/env bash
# Checks the checker: every pack of testdata/bad has to be refused for the reason its folder is named after, and the
# example has to pass. A checker that lets everything through is found here. With --run it takes testdata/bad-run instead,
# whose mistakes show only when the code runs, and testdata/good.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
failed=0
n=0
set_="bad" least=50 how=(--static) fine=(testdata/example/packs/*)
[ "${1:-}" != --run ] || { set_="bad-run" least=8 how=() fine=(testdata/good/packs/*); }
for dir in "testdata/$set_"/*/; do
  dir="${dir%/}"
  name="$(basename "$dir")"
  code="${name%%.*}"
  against=()
  [ ! -d "$dir/main" ] || against=(--against "$dir/main")
  status=0
  said="$(bash scripts/popcan.sh pack check --community ${how[@]+"${how[@]}"} --json ${against[@]+"${against[@]}"} "$dir"/packs/*)" || status=$?
  n=$((n + 1))
  if [ "$status" -ne 1 ] || ! tr -d ' \n' <<<"$said" | grep -qF "\"code\":\"$code\""; then
    echo "bad: $dir was not refused with $code (exit $status)" >&2
    failed=1
  fi
done
[ "$n" -gt "$least" ] || { echo "bad: only $n packs in testdata/$set_" >&2; failed=1; }
bash scripts/popcan.sh pack check --community ${how[@]+"${how[@]}"} "${fine[@]}" || { echo "bad: ${fine[*]} does not pass" >&2; failed=1; }
exit "$failed"
