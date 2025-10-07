#!/bin/bash
set -e

NATS_URL=${NATS_URL:-"nats://127.0.0.1:4222"}
HOST=$(echo $NATS_URL | sed -E 's#nats://([^:/]+).*#\1#')
PORT=$(echo $NATS_URL | sed -E 's#.*:([0-9]+).*#\1#')

echo "🛡️  Checking NATS bus at $HOST:$PORT ..."

# Use bash /dev/tcp instead of nc
if (echo > /dev/tcp/$HOST/$PORT) >/dev/null 2>&1; then
  echo "✅ NATS bus is alive at $NATS_URL"
  echo "🚀 Launching orchestrator via run_allbots.sh"
  ./run_allbots.sh
else
  echo "❌ NATS bus not reachable at $NATS_URL"
  echo "⚠️  Mesh startup aborted to prevent exit-code storm."
  exit 1
fi

