#!/usr/bin/env bash
set -euo pipefail
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"
pwd
mkdir -p linux_lab/docs
cd linux_lab
printf "Line 1: Linux system administration\nLine 2: Command line interface basics\n" > sample.txt
cp -v sample.txt docs/sample_backup.txt
mv -v sample.txt primary.txt
cat -n primary.txt
whereis ls
whatis cat || true
whatis less || true
