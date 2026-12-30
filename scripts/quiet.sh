#!/usr/bin/env bash
# Runs a command in a job of GitHub, so that nothing it prints is taken as a command to the job, and puts what it said
# into the summary of the job as plain text: quiet.sh <title> <command>...
set -uo pipefail
export LC_ALL=C
title="$1"
shift
said="$(mktemp)"
trap 'rm -f "$said"' EXIT
token="$(od -An -N16 -tx1 /dev/urandom | tr -d ' \n')"
echo "::stop-commands::$token"
"$@" 2>&1 | tee "$said"
status="${PIPESTATUS[0]}"
printf '\n::%s::\n' "$token"
if [ -n "${GITHUB_STEP_SUMMARY:-}" ]; then
  {
    printf '### %s\n\n' "$title"
    head -c 300000 "$said" | tr -d '\r' | sed 's/^/    /'
    printf '\n\n'
  } >>"$GITHUB_STEP_SUMMARY"
fi
exit "$status"
