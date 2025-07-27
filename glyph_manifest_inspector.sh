#!/bin/bash

# 🔍 glyph_manifest_inspector.sh
META_FILE="ScrollChain_Meta.json"
VISUAL_DIR="visuals/"
FEEDBACK_DIR="symbolic_feedback/"
AGENTS_DIR="./"

echo "🔎 Inspecting glyph manifest integrity..."
echo "----------------------------------------"

# Parse JSON blocks
AGENTS=$(grep -o '"glyph_agents": 

\[.*\]

' "$META_FILE" | sed 's/.*

\[//;s/\]

.*//' | tr -d '"' | tr ',' '\n')
CIDS=$(grep -o '"activated_CIDs": 

\[.*\]

' "$META_FILE" | sed 's/.*

\[//;s/\]

.*//' | tr -d '"' | tr ',' '\n')

# Check each CID alignment
for CID in $CIDS; do
  echo "🌀 Checking CID: $CID"
  
  VISUAL_PATH="${VISUAL_DIR}${CID}"
  FEEDBACK_PATH="${FEEDBACK_DIR}/feedback_${CID//[^0-9]/}.log"

  [[ -f "$VISUAL_PATH" ]] && echo "✅ Visual exists: $VISUAL_PATH" || echo "❌ Missing visual file."

  [[ -f "$FEEDBACK_PATH" ]] && echo "📎 Feedback log found: $FEEDBACK_PATH" || echo "⚠️ No feedback log."

  # Optional: Linkage trace to agent
  LINKED=false
  for AGENT in $AGENTS; do
    grep -q "$CID" "$AGENTS_DIR/$AGENT" 2>/dev/null && LINKED=true
  done
  $LINKED && echo "🔗 CID linked inside an agent script." || echo "⛓️ No symbolic linkage detected."

  echo ""
done
