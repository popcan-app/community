#!/usr/bin/env bash
# Prints one line of popcan.lock: lock.sh image|runner|commit. POPCAN_LOCK names another file than the one here.
set -euo pipefail
export LC_ALL=C
file="${POPCAN_LOCK:-$(cd "$(dirname "$0")/.." && pwd)/.github/popcan.lock}"
digest='@sha256:[0-9a-f]{64}$'
case "${1:-}" in
  image) form="^ghcr\.io/popcan-app/popcan$digest" ;;
  runner) form="^ghcr\.io/popcan-app/agents$digest" ;;
  commit) form='^[0-9a-f]{40}$' ;;
  *) echo "lock: name image, runner or commit" >&2; exit 2 ;;
esac
value="$(sed -n "s/^$1 = *//p" "$file")"
[ -n "$value" ] || { echo "lock: $1 is not set in .github/popcan.lock yet; a release of Popcan with the command \"popcan pack\" goes there" >&2; exit 1; }
[[ $value =~ $form ]] || { echo "lock: $1 in .github/popcan.lock has not the right form" >&2; exit 1; }
printf '%s\n' "$value"
