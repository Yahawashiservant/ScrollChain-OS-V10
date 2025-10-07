#!/bin/bash
set -e
export NATS_URL=${NATS_URL:-"nats://2.tcp.ngrok.io:16007"}
echo "🌐 Using NATS_URL=$NATS_URL"

# stop old
pkill -f "node .*agents/.*-agent.js" || true
pkill -f "mesh_orchestrator.js" || true
pkill -f "server.js" || true
sleep 1

# background hydration
mkdir -p logs
echo "💧 Hydrating (bg)..."
nohup ./hydrate_all.sh > logs/hydrate_all.log 2>&1 &

# start orchestrator (single source of truth)
echo "🚀 Starting orchestrator..."
nohup node mesh_orchestrator.js start > logs/mesh.log 2>&1 &

# DO NOT run run_all_agents.sh (avoid double-spawn)
# ./run_all_agents.sh

# cockpit
echo "🖥️ Starting cockpit (3000)..."
nohup node server.js > logs/cockpit.log 2>&1 &

# status
./generate_vertical_status.sh
echo "✅ Mesh bridged. Cockpit at https://ScrollChain-OS-V10.keithwhitfield.repl.co"
echo "📜 tail -f logs/hydrate_all.log"
