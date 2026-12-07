#!/usr/bin/env bash
set -euo pipefail
echo "User: $(whoami)"
echo "Home: $HOME"
echo "Shell: $SHELL"
id
uname -a
uptime
free -h
hostname
date
cal 2>/dev/null || echo "cal command not installed"
tty || true
man --version | head -n 1
help cd | head -n 4
history 5 || true
