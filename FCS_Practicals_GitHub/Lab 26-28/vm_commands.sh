#!/usr/bin/env bash
set -euo pipefail
pwd
ls
mkdir -p lab
cd lab
echo "Virtualization Lab" > test.txt
cat test.txt
uname -a
free -h
