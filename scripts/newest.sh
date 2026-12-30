#!/usr/bin/env bash
# Prints a popcan.lock for the newest release of Popcan. The night checks with it; .github/popcan.lock stays as it is.
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")/.."
tags="$(git ls-remote --tags https://github.com/popcan-app/popcan 'refs/tags/v*')"
tag="$(sed -nE 's|^[0-9a-f]{40}	refs/tags/(v[0-9]+\.[0-9]+\.[0-9]+)(\^\{\})?$|\1|p' <<<"$tags" | sort -uV | tail -n 1)"
[ -n "$tag" ] || { echo "newest: popcan-app/popcan has no release" >&2; exit 1; }
commit="$(awk -v tag="refs/tags/$tag" '$2 == tag { plain = $1 } $2 == tag "^{}" { peeled = $1 } END { print peeled ? peeled : plain }' <<<"$tags")"
digest="$(docker buildx imagetools inspect "ghcr.io/popcan-app/popcan:${tag#v}" --format '{{.Manifest.Digest}}')"
[[ $digest =~ ^sha256:[0-9a-f]{64}$ ]] || { echo "newest: no image of $tag" >&2; exit 1; }
echo "image = ghcr.io/popcan-app/popcan@$digest"
sed -n '/^runner =/p' .github/popcan.lock
echo "commit = $commit"
