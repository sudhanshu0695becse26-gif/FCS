#!/usr/bin/env bash
set -euo pipefail
echo "=== top snapshot ==="
top -b -n 1 | head -n 12
echo "=== htop ==="
if command -v htop >/dev/null 2>&1; then
    echo "htop is installed; run htop for its interactive display (F10 to exit)."
else
    echo "htop not installed. Install with: sudo apt update && sudo apt install htop"
fi
echo "=== vmstat ==="
vmstat 1 3
echo "=== iostat ==="
if command -v iostat >/dev/null 2>&1; then
    iostat
else
    echo "iostat not installed. Install with: sudo apt install sysstat"
fi
echo "=== free -h ==="
free -h
