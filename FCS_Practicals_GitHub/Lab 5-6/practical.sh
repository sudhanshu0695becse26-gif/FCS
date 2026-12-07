#!/usr/bin/env bash
set -euo pipefail
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"
printf "Current directory: "; pwd
mkdir -pv -m 755 app/build/logs/2026
cd app
printf "Logical path: "; pwd -L
printf "Physical path: "; pwd -P
cd "$WORK"
rmdir -pv app/build/logs/2026
