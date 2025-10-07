#!/bin/bash
set -e

# ==========================================
# ScrollChain OS Launcher (Replit)
# Starts orchestrator, status, and cockpit
# ==========================================

# 1. Ensure NATS_URL is set
export NATS_URL=${NATS_URL:-"nats://127.0.0.1:4222"}
echo "🌐 Using NATS_URL=$NATS_URL"

# 2. Kill any old processes
pkill -f "mesh_orchestrator.js" || true
pkill -f "server.js" || true
sleep 1

# 3. Start orchestrator (self-discovering)
echo "🚀 Starting ScrollChain Orchestrator..."
nohup node mesh_orchestrator.js start > logs/mesh.log 2>&1 &

# 4. Wait for agents to initialize
echo "⏳ Waiting for agents..."
sleep 5

# 5. Generate vertical status
echo "📡 Generating vertical status..."
./generate_vertical_status.sh

# 6. Start cockpit server (Express/Node)
echo "🖥️  Starting cockpit server on port 3000..."
nohup node server.js > logs/cockpit.log 2>&1 &

# 7. Show summary
echo "✅ Mesh launched!"
echo "📊 Current verticals:"
cat vertical_status.json
echo
echo "🔗 Cockpit available at: https://ScrollChain-OS-V10.keithwhitfield.repl.co"

