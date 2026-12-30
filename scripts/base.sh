#!/usr/bin/env bash
# Writes the packs, the lock and the pinned repositories of the commit a change starts from:
# base.sh <commit> <folder> <lock file> <siblings file>. Without such a commit, as on the first push, the folder has no
# packs and the two files are those here. Files are read by their objects, so .gitattributes has no say.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
base="$1" folder="$2" lock="$3" siblings="$4"
mkdir -p "$folder/packs"
if [[ $base =~ ^[0-9a-f]{40}$ ]] && git cat-file -e "$base^{commit}" 2>/dev/null; then
  list="$(mktemp)"
  trap 'rm -f "$list"' EXIT
  git ls-tree -r -z --full-tree "$base" -- packs >"$list"
  while IFS= read -r -d '' line; do
    path="${line#*$'\t'}"
    read -r mode _ object <<<"${line%%$'\t'*}"
    case "$mode" in
      100644 | 100755) ;;
      *) echo "base: $base has something in packs/ that is no plain file" >&2; exit 1 ;;
    esac
    mkdir -p "$folder/$(dirname "$path")"
    git cat-file blob "$object" >"$folder/$path"
  done <"$list"
  git cat-file blob "$base:.github/popcan.lock" >"$lock"
  git cat-file blob "$base:siblings.toml" >"$siblings"
else
  cp .github/popcan.lock "$lock"
  cp siblings.toml "$siblings"
fi
