#!/bin/bash

echo "🜕 Safe glyph feedback loop initiated."

LOG_PATH="vault_logs/feedback_loop_log_$(date +"%Y%m%d_%H%M%S").log"

while true; do
  echo "🔁 $(date) — Glyph echo active" >> "$LOG_PATH"
  sleep 5
done
