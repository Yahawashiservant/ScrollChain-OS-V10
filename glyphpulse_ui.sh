chmod +x glyphpulse_ui.sh#!/bin/bash 
./glyphpulse_ui.sh
# 🎇 glyphpulse_ui.sh Purpose: 
# Visualize lineage logs and CID seal 
# state as real-time SVG dashboard

LOG_DIR="vault_logs/"
VISUAL_DIR="visuals/"
DASHBOARD_FILE="${VISUAL_DIR}/glyphpulse_dashboard.svg"

echo "🔄 Rendering glyphpulse dashboard from lineage logs..."

mkdir -p "$VISUAL_DIR"

# Parse last log snapshot
LATEST_LOG=$(ls -t "$LOG_DIR"/lineage_log_*.log 2>/dev/null | head -n 1)

if [ -z "$LATEST_LOG" ]; then
  echo "⚠️ No lineage logs found."
  exit 1
fi

echo "📂 Using latest snapshot: $LATEST_LOG"

# Parse log contents
CID_COUNT=$(grep "Activated CIDs:" "$LATEST_LOG" | awk '{print $NF}')
AGENTS=$(grep "→" "$LATEST_LOG" | awk '{print $1}')
HASHES=$(grep "→" "$LATEST_LOG" | awk '{print $3}')

# Start SVG rendering
cat <<EOF > "$DASHBOARD_FILE"
<svg xmlns="http://www.w3.org/2000/svg" width="800" height="600">
  <style>
    text { font-family: monospace; font-size: 14px; }
    .cid { fill: #2ecc71; }
    .hash { fill: #3498db; }
  </style>
  <text x="20" y="30" fill="#e74c3c">Glyphpulse Dashboard — CID Braiding</text>
  <text x="20" y="60">🌀 Total CIDs Activated: $CID_COUNT</text>
EOF

Y=100
for i in $(seq 1 $(echo "$AGENTS" | wc -l)); do
  AGENT=$(echo "$AGENTS" | sed -n "${i}p")
  HASH=$(echo "$HASHES" | sed -n "${i}p")
  echo "  <text x=\"20\" y=\"$Y\" class=\"cid\">$AGENT</text>" >> "$DASHBOARD_FILE"
  echo "  <text x=\"320\" y=\"$Y\" class=\"hash\">$HASH</text>" >> "$DASHBOARD_FILE"
  Y=$((Y + 20))
done

echo "</svg>" >> "$DASHBOARD_FILE"

echo "✅ Dashboard saved: $DASHBOARD_FILE"

