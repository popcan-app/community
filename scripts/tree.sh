#!/usr/bin/env bash
# Refuses files nobody expects outside of packs, links, and .gitattributes anywhere: it would make git hand out other bytes
# than people read.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
list="$(mktemp)"
trap 'rm -f "$list"' EXIT
git ls-files -z --stage >"$list"
failed=0
n=0
while IFS= read -r -d '' line; do
  n=$((n + 1))
  path="${line#*$'\t'}"
  why=
  case "${line%% *}" in 100644 | 100755) ;; *) why="is a link or another repository; bring the file itself" ;; esac
  case "/$path" in */.gitattributes | */.gitmodules) why="would change how git reads the others; take it out" ;; esac
  case "$path" in
    .github/* | cla/*.md | docs/*.md | schema/pack.schema.json | scripts/*.sh | testdata/*) ;;
    packs/*/*) ;;
    .gitignore | AGENTS.md | CLA.md | CLAUDE.md | CONTRIBUTING.md | LICENSE | Makefile | NOTICE | README.md | RULES.md | SECURITY.md | formula.toml | siblings.toml) ;;
    *) why="has no place here; what belongs to a pack goes into packs/<id>/" ;;
  esac
  [ -z "$why" ] || { printf 'tree: %q %s\n' "$path" "$why" >&2; failed=1; }
done <"$list"
[ "$n" -gt 0 ] || { echo "tree: git names no files" >&2; exit 1; }
exit "$failed"
