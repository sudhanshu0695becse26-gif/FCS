#!/usr/bin/env bash
set -euo pipefail
gcc -Wall -Wextra -std=c11 hello.c -o hello
./hello
make
./test.exe
