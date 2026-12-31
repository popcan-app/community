#!/usr/bin/env bash
# Runs a command of Popcan on this repository: popcan.sh pack check ... POPCAN is the path of a program to use.
# Without it the image of .github/popcan.lock is used. That container has no network and sees the repository, and the
# folder MAIN (a whole path), only to read, under the same paths as here. "pack readme" without --check writes, as you.
# A whole check runs packs in containers of their own, so it needs the socket of Docker.
set -euo pipefail
cd "$(dirname "$0")/.."
if [ -n "${POPCAN:-}" ]; then
  exec "$POPCAN" "$@"
fi
command -v docker >/dev/null || { echo "popcan: install Docker, or set POPCAN to the path of the program popcan" >&2; exit 1; }
image="$(bash scripts/lock.sh image)"
options=(--rm --network none --read-only --cap-drop ALL --security-opt no-new-privileges --tmpfs /tmp -w "$PWD")
case " $* " in
  *" readme --check "*) options+=(-v "$PWD:$PWD:ro") ;;
  *" readme "*) options+=(-v "$PWD:$PWD" --user "$(id -u):$(id -g)") ;;
  *) options+=(-v "$PWD:$PWD:ro") ;;
esac
[ -z "${MAIN:-}" ] || options+=(-v "$MAIN:$MAIN:ro")
case " $* " in
  *" --static "* | *" schema "* | *" readme "*) ;;
  *)
    socket=/var/run/docker.sock
    options+=(-v "$socket:$socket" --group-add "$(stat -c %g "$socket" 2>/dev/null || stat -f %g "$socket")")
    ;;
esac
exec docker run "${options[@]}" "$image" "$@"
