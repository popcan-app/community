#!/usr/bin/env bash
# Writes the packs and the lock of the commit a change starts from: base.sh <commit> <folder> <lock file>.
# Without such a commit, as on the first push, the folder has no packs and the lock is the one here.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
base="$1" folder="$2" lock="$3"
mkdir -p "$folder/packs"
if [[ $base =~ ^[0-9a-f]{40}$ ]] && git cat-file -e "$base^{commit}" 2>/dev/null; then
  if git cat-file -e "$base:packs" 2>/dev/null; then
    git archive "$base" packs | tar -x -C "$folder"
  fi
  git show "$base:.github/popcan.lock" >"$lock"
else
  cp .github/popcan.lock "$lock"
fi
