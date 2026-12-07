#!/usr/bin/env bash
set -euo pipefail
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"
git init -q
git config user.name "Lab Student"
git config user.email "student@example.com"
printf "# Git Fundamentals Demo\n" > README.md
printf "console.log('Hello Git');\n" > app.js
git status --short
git add README.md
git add .
git status --short
git commit -m "Initial commit: Add README.md and app.js"
printf "This lab covers basic Git operations.\n" >> README.md
git diff
git add README.md
git commit -m "docs: Update README with lab summary"
git log --oneline
