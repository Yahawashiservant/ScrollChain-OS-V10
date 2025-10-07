#!/bin/bash
# Orchestrator is the single source of truth.
./generate_vertical_status.sh || true
echo "ℹ️ run_all_agents skipped (orchestrator manages agents)."
