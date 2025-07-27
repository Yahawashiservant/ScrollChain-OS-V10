 #!/bin/bash

# 🧬 glyph_lineage_daemon.sh
# Purpose: Periodically echo glyph lineage, entropy scan, and seal integrity

INTERVAL=300  # seconds
META_FILE="ScrollChain_Meta.json"
LOG_DIR="vault_logs/"
ENTROPY_AGENT="./vault_entropy_score.sh"

echo "🔄 Starting glyph lineage echo daemon..."
mkdir -p "$LOG_DIR"

while true; do
  TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
  LOGFILE="${LOG_DIR}/lineage_log_$(date +%Y%m%d_%H%M%S).log"

  echo "🧬 Glyph Lineage Snapshot — $TIMESTAMP" > "$LOGFILE"
  echo "----------------------------------------" >> "$LOGFILE"

  # CID count
  CID_COUNT=$(grep -o '"activated_CIDs": 

\[.*\]

' "$META_FILE" | grep -o 'cid_' | wc -l)
  echo "🌀 Activated CIDs: $CID_COUNT" >> "$LOGFILE"

  # Agent seal hash scan
  echo "🔐 Glyph Agent Seals:" >> "$LOGFILE"
  AGENTS=$(grep -o '"glyph_agents": 

\[.*\]

' "$META_FILE" | sed 's/.*

\[//;s/\]

.*//' | tr -d '"' | tr ',' '\n')
  for AGENT in $AGENTS; do
    [[ -f "$AGENT" ]] && HASH=$(md5sum "$AGENT" | awk '{print $1}') || HASH="❌ Missing"
    echo "$AGENT → $HASH" >> "$LOGFILE"
  done

  # Entropy scan
  if [ -f "$ENTROPY_AGENT" ]; then
    echo "⚛️ Entropy Feedback:" >> "$LOGFILE"
    bash "$ENTROPY_AGENT" >> "$LOGFILE"
  else
    echo "⚠️ Entropy agent not found." >> "$LOGFILE"
  fi

  echo "🪄 Echo sealed: $LOGFILE"
  sleep "$INTERVAL"
done
