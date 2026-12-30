#!/usr/bin/env bash
# Prints the ids of packs that differ between a commit and HEAD, one on a line: changed.sh [--server] <commit>.
# A commit nobody knows, as on the first push, means all packs. Packs that were taken away are left out.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
server=
[ "${1:-}" != --server ] || { server=1; shift; }
base="${1:-}"
if [[ $base =~ ^[0-9a-f]{40}$ ]] && git cat-file -e "$base^{commit}" 2>/dev/null; then
  list="$(git diff --no-ext-diff --no-renames --name-only -z "$base" HEAD -- packs | tr '\0' '\n' | cut -d/ -f2 | sort -u)"
else
  list="$(git ls-tree -d --name-only HEAD:packs)"
fi
while IFS= read -r id; do
  [ -n "$id" ] || continue
  [ -d "packs/$id" ] || continue
  [[ $id =~ ^[a-z0-9][a-z0-9-]{0,63}$ ]] || { echo "changed: packs/ has a folder whose name no pack can have" >&2; exit 1; }
  [ -z "$server" ] || [ -d "packs/$id/files/server/$id" ] || continue
  printf '%s\n' "$id"
done <<<"$list"
