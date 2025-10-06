#!/bin/bash
set -e

echo "🚀 ScrollChain Cockpit Push Script"

if [ ! -d ".git" ]; then
  echo "🔧 Initializing git repo..."
  git init
  git remote add origin https://github.com/Yahawashiservant/ScrollChain-OS-V10.git
else
  echo "🔧 Git repo already initialized."
  git remote set-url origin https://github.com/Yahawashiservant/ScrollChain-OS-V10.git
fi

echo "📂 Staging changes..."
git add -A

COMMIT_MSG="Update from Ubuntu mesh: $(date '+%Y-%m-%d %H:%M:%S')"
echo "📝 Committing: $COMMIT_MSG"
git commit -m "$COMMIT_MSG" || echo "⚠️ No changes to commit."

echo "📤 Pushing to GitHub..."
git branch -M main
git push -u origin main

echo "✅ Push complete. Now run ./deploy.sh in Replit to pull and relaunch."
