#!/usr/bin/env bash
# Runs a command without a network, as the same person: offline.sh <command>... For the machines of GitHub.
set -euo pipefail
exec sudo -E unshare --net -- setpriv --reuid "$(id -u)" --regid "$(id -g)" --init-groups --inh-caps=-all -- env "PATH=$PATH" "HOME=$HOME" "$@"
