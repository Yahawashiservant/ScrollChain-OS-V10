#!/bin/bash
set -e

echo "🚀 ScrollChain Cockpit Deploy Script"

# Ensure git is initialized and remote is set to your GitHub repo
if [ ! -d ".git" ]; then
  echo "🔧 Initializing git repo..."
  git init
  git remote add origin https://github.com/Yahawashiservant/ScrollChain-OS-V10.git
else
  echo "🔧 Git repo already initialized."
  git remote set-url origin https://github.com/Yahawashiservant/ScrollChain-OS-V10.git
fi

# Fetch and reset to latest main branch
echo "📥 Pulling latest code from GitHub..."
git fetch origin main
git reset --hard origin/main

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Relaunch the cockpit
echo "▶️ Starting cockpit server..."
npm run start
