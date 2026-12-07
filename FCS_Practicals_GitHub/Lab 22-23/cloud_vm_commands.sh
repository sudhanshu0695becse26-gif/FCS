#!/usr/bin/env bash
set -euo pipefail
pwd
ls
mkdir -p cloudlab
cd cloudlab
echo "Hello Cloud" > test.txt
cat test.txt
