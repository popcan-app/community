#!/usr/bin/env bash
# Checks the form of the documents and that every link to a file of this repository leads somewhere. The README of a pack is
# made and has its own form; it may lead to the README of a pack beside it and to nothing else outside.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
failed=0
say() { echo "documents: $*" >&2; failed=1; }

for f in README.md RULES.md AGENTS.md CLAUDE.md CONTRIBUTING.md SECURITY.md CLA.md docs/{RULES,PLAN,ARCHITECTURE,DECISIONS,QUESTIONS,SETTINGS}.md; do
  [ -f "$f" ] && [ ! -L "$f" ] || say "$f is missing"
done

for f in *.md docs/*.md packs/*/README.md; do
  [ -f "$f" ] || continue
  case "$f" in CLAUDE.md | docs/RULES.md | CLA.md | CONTRIBUTING.md | packs/*) form= ;; *) form=1 ;; esac
  if [ -n "$form" ]; then
    [ "$(head -n 1 "$f" | cut -c1-2)" = "# " ] || say "$f does not begin with a title"
    [ -z "$(tail -c 1 "$f")" ] || say "$f does not end with a new line"
    ! grep -nE '[[:space:]]$' "$f" >&2 || say "$f has spaces at the end of these lines"
    ! grep -nE '<(script|iframe|img|object|embed|style)' "$f" >&2 || say "$f has HTML in these lines; write Markdown"
  fi
  while IFS= read -r link; do
    case "$link" in
      '' | \#* | mailto:* | https://*) continue ;;
      http://*) say "$f links $link without https"; continue ;;
      /*) say "$f links $link; write the path from the document"; continue ;;
    esac
    at="$(dirname "$f")/${link%%#*}"
    [ -e "$at" ] || say "$f links $link, which is not there"
    case "$f" in packs/*) [[ $link != *..* || $link =~ ^\.\./[a-z0-9-]+/README\.md$ ]] || say "$f links $link outside of its pack" ;; esac
  done < <(awk '/^```/ { code = !code; next } !code' "$f" | sed 's/`[^`]*`//g' | grep -oE '\]\([^) ]*' | cut -c3- || true)
done
exit "$failed"
