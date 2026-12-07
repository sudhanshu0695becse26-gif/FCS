#!/usr/bin/env bash
set -euo pipefail
pwd
ls
mkdir -p cloudlab
cd cloudlab
echo "Cloud Computing Lab" > test.txt
cat test.txt
whoami
free -h
df -h
uname -a
