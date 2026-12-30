#!/usr/bin/env bash
# Tests the scripts here on copies of this repository: what a change of git's settings, a stranger's pins or a night
# without results would do.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
failed=0
wrong() { echo "selftest: $*" >&2; failed=1; }

copy="$work/copy"
mkdir -p "$copy"
git ls-files -z | while IFS= read -r -d '' f; do
  mkdir -p "$copy/$(dirname "$f")"
  cp -P "$f" "$copy/$f"
done
git_() { git -C "$copy" -c user.name=test -c user.email=test@example.org -c commit.gpgsign=false -c core.hooksPath=/dev/null "$@"; }
git_ init -q
git_ add -A
git_ commit -q -m base
bash "$copy/scripts/tree.sh" 2>/dev/null || wrong "tree refuses the files that are here"

printf 'packs/** export-ignore\n' >"$copy/.gitattributes"
git_ add -A
git_ commit -q -m attributes
! bash "$copy/scripts/tree.sh" 2>/dev/null || wrong "tree lets .gitattributes through"
base="$(git_ rev-parse HEAD)"
printf '[siblings]\nformula = "%040d"\n' 0 >"$copy/siblings.toml"
bash "$copy/scripts/base.sh" "$base" "$work/main" "$work/lock" "$work/siblings"
diff -r "$copy/packs" "$work/main/packs" >/dev/null || wrong "base has not all packs of the commit before"
cmp -s "$work/siblings" siblings.toml || wrong "base takes the pins of the change"
ln -s README.md "$copy/link"
git_ add link
! bash "$copy/scripts/tree.sh" 2>/dev/null || wrong "tree lets a link through"

night() { DRY=1 OPEN="${1:-}" GITHUB_REPOSITORY=popcan-app/community bash "$copy/scripts/issues.sh" "$work/results"; }
mkdir "$work/results"
! night >/dev/null 2>&1 || wrong "a night without any result is good"
for id in audiobookshelf memos mealie; do
  mkdir -p "$copy/keep/$id"
  cp -R "$copy/packs/$id/." "$copy/keep/$id/"
done
rm -rf "$copy/packs"
mv "$copy/keep" "$copy/packs"
for id in audiobookshelf memos mealie; do
  for kind in pack server; do
    for machine in ubuntu-24.04 ubuntu-24.04-arm; do echo good >"$work/results/$id.$kind.$machine"; done
  done
done
rm "$work/results/audiobookshelf.server.ubuntu-24.04-arm"
echo unknown >"$work/results/mealie.server.ubuntu-24.04"
said="$(night "$(printf '5\tmealie fails at night\n6\tmemos fails at night')")"
grep -q 'title audiobookshelf fails' <<<"$said" || wrong "a pack without a result gets no issue"
grep -q 'issue close 6' <<<"$said" || wrong "the issue of a good pack stays open"
! grep -q 'mealie' <<<"$said" || wrong "a night that knows nothing changes an issue"
exit "$failed"
