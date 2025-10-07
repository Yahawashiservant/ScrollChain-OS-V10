#!/bin/bash
set -e

# ==========================================
# ScrollChain Mesh Watchdog
# Keeps mesh synced with GitHub and self-healing
# ==========================================

REPO_URL="git@github.com:Yahawashiservant/ScrollChain-OS-V10.git"
BRANCH="main"

echo "🛡️  ScrollChain Mesh Watchdog starting..."
echo "📡 Repo: $REPO_URL ($BRANCH)"

NATS_URL=${NATS_URL:-"nats://127.0.0.1:4222"}
HOST=$(echo $NATS_URL | sed -E 's#nats://([^:/]+).*#\1#')
PORT=$(echo $NATS_URL | sed -E 's#.*:([0-9]+).*#\1#')

check_nats() {
  if command -v nc >/dev/null 2>&1; then
    nc -z -w2 $HOST $PORT
  else
    (echo > /dev/tcp/$HOST/$PORT) >/dev/null 2>&1
  fi
}

while true; do
  echo "🔄 Watchdog cycle at $(date)"

  # Pull latest from GitHub
  if [ -d .git ]; then
    echo "📥 Pulling latest changes from $BRANCH..."
    git fetch origin $BRANCH
    git reset --hard origin/$BRANCH
  else
    echo "⚠️  No .git directory found, skipping sync."
  fi

  # Check NATS
  if check_nats; then
    echo "✅ NATS bus alive at $NATS_URL"
    ./vertical_guard.sh
  else
    echo "❌ NATS bus unreachable at $NATS_URL"
    echo "⚠️  Skipping orchestrator restart this cycle."
  fi

  # Generate status JSON
  ./generate_vertical_status.sh

  # Push status back to GitHub
  if [ -d .git ]; then
    git add vertical_status.json
    git commit -m "Watchdog update: vertical status at $(date)" || true
    git push origin $BRANCH || true
    echo "📤 Status pushed to GitHub."
  fi

  echo "⏳ Sleeping 60s before next cycle..."
  sleep 60
done

