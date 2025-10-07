#!/bin/bash
set -e

# ==========================================
# ScrollChain Mesh Launcher
# Restarts orchestrator and verifies verticals
# ==========================================

echo "🚀 Restarting ScrollChain Mesh..."
pkill -f "mesh_orchestrator.js" || true
sleep 1

# Start orchestrator in background
nohup node mesh_orchestrator.js start > logs/mesh.log 2>&1 &

echo "⏳ Waiting for agents to initialize..."
sleep 5

echo "📡 Generating vertical status..."
./generate_vertical_status.sh

echo "📊 Current verticals:"
cat vertical_status.json
