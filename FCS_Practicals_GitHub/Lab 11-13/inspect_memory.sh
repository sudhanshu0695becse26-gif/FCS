#!/usr/bin/env bash
set -euo pipefail
echo "=== free -h ==="
free -h
echo "=== vmstat 1 3 ==="
vmstat 1 3
echo "=== Compile memory examples ==="
gcc -Wall -Wextra -std=c11 sbrk_demo.c -o sbrk_demo
gcc -Wall -Wextra -std=c11 malloc_demo.c -o malloc_demo
gcc -Wall -Wextra -std=c11 memory_touch.c -o memory_touch
echo "Run ./sbrk_demo, ./malloc_demo and ./memory_touch separately."
