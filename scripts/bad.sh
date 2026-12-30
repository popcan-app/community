#!/usr/bin/env bash
# Checks the checker: every pack of testdata/bad has to be refused for the reason its folder is named after, and the
# example has to pass. A checker that lets everything through is found here.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
failed=0
n=0
for dir in testdata/bad/*/; do
  dir="${dir%/}"
  name="$(basename "$dir")"
  code="${name%%.*}"
  against=()
  [ ! -d "$dir/main" ] || against=(--against "$dir/main")
  status=0
  said="$(bash scripts/popcan.sh pack check --community --static --json ${against[@]+"${against[@]}"} "$dir"/packs/*)" || status=$?
  n=$((n + 1))
  if [ "$status" -ne 1 ] || ! tr -d ' \n' <<<"$said" | grep -qF "\"code\":\"$code\""; then
    echo "bad: $dir was not refused with $code (exit $status)" >&2
    failed=1
  fi
done
[ "$n" -gt 50 ] || { echo "bad: only $n packs in testdata/bad" >&2; failed=1; }
bash scripts/popcan.sh pack check --community --static testdata/example/packs/* || { echo "bad: the example does not pass" >&2; failed=1; }
exit "$failed"
