#!/bin/bash

# 🧬 glyph_lineage_daemon.sh
INTERVAL=300  # seconds
META_FILE="ScrollChain_Meta.json"
LOG_DIR="vault_logs/"
ENTROPY_AGENT="./vault_entropy_score.sh"

echo "🔄 Starting lineage echo daemon..."
mkdir -p "$LOG_DIR"

while true; do
  TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
  LOGFILE="${LOG_DIR}/lineage_log_$(date +%Y%m%d_%H%M%S).log"

  echo "🧬 Glyph lineage check at $TIMESTAMP" > "$LOGFILE"
  
  # CID Count
  CID_COUNT=$(grep -o '"activated_CIDs": 

\[.*\]

' "$META_FILE" | grep -o 'cid_' | wc -l)
  echo "🌀 Total activated CIDs: $CID_COUNT" >> "$LOGFILE"
  
  # Agent checksum pulse
  echo "🔍 Glyph agent seals:" >> "$LOGFILE"
  for AGENT in $(grep -o '"glyph_agents": 

\[.*\]

' "$META_FILE" | sed 's/.*

\[//;s/\]

.*//' | tr -d '"' | tr ',' '\n'); do
    HASH=$(md5sum "$AGENT" 2>/dev/null | awk '{print $1}')
    echo "$AGENT → $HASH" >> "$LOGFILE"
  done

  # Entropy Scan
  [[ -f "$ENTROPY_AGENT" ]] && echo "⚛️ Entropy scan:" >> "$LOGFILE" && bash "$ENTROPY_AGENT" >> "$LOGFILE"

  echo "🪄 Lineage snapshot logged to $LOGFILE"
  sleep "$INTERVAL"
done

