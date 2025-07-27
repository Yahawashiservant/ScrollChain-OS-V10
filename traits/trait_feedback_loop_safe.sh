#!/bin/bash

# 🧠 ScrollChainOS Feedback Trait: Fork-conscious glyph echo loop

LOG_DIR="vault_logs/"
LOG_FILE="${LOG_DIR}/feedback_loop_safe_$(date +%Y%m%d_%H%M%S).log"

echo "🜕 Feedback loop trait activated: $LOG_FILE"
mkdir -p "$LOG_DIR"

while true; do
  TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
  echo "🔁 [$TIMESTAMP] Glyph feedback pulse active" >> "$LOG_FILE"
  sleep 5
done
