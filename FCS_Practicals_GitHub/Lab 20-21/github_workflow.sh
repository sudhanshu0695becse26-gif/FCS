#!/usr/bin/env bash
set -euo pipefail
: "${REMOTE_URL:?Set REMOTE_URL to your own GitHub repository URL}"
WORK="${1:-github-sync-demo}"
mkdir -p "$WORK"
cd "$WORK"
git init
git config user.name "${GIT_USER_NAME:-Lab Student}"
git config user.email "${GIT_USER_EMAIL:-student@example.com}"
printf "# GitHub Synchronization Lab\n" > README.md
printf "console.log('Sync complete!');\n" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin "$REMOTE_URL"
git remote -v
git push -u origin main
# Clone into a separate directory after the first push succeeds:
cd ..
git clone "$REMOTE_URL" cloned_project
cd cloned_project
git log --oneline
printf "New line added from secondary environment.\n" >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push
# Pull the remote update in the original checkout manually:
# cd ../github-sync-demo && git pull origin main
