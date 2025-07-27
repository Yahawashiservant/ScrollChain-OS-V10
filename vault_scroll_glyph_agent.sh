#!/bin/bash

# 🔮 vault_scroll_glyph_agent.sh
# Purpose: Vault agent into ScrollChain symbolic registry with echo feedback

AGENT_NAME="scroll_aura_patch_verified.sh"
AGENT_PATH="./$AGENT_NAME"
META_FILE="ScrollChain_Meta.json"
CID="cid_visual_index_11410.svg"
FEEDBACK_LOG="symbolic_feedback/feedback_11410.log"

# Step 1: Confirm Agent Exists
if [ ! -f "$AGENT_PATH" ]; then
  echo "❌ Agent '$AGENT_PATH' not found. Please create or upload it first."
  exit 1
fi
echo "✅ Agent script '$AGENT_PATH' found."

# Step 2: Update ScrollChain Meta registry
echo "🔁 Updating $META_FILE..."

# Ensure metadata file exists
if [ ! -f "$META_FILE" ]; then
  echo "Creating new $META_FILE..."
  echo '{ "glyph_agents": [], "activated_CIDs": [] }' > "$META_FILE"
fi

# Insert agent name
grep -q "$AGENT_NAME" "$META_FILE" || \
  sed -i "/\"glyph_agents\": 

\[/a \ \ \ \ \"$AGENT_NAME\"," "$META_FILE"

# Insert CID
grep -q "$CID" "$META_FILE" || \
  sed -i "/\"activated_CIDs\": 

\[/a \ \ \ \ \"$CID\"," "$META_FILE"

echo "✅ Metadata update complete."

# Step 3: Echo CID Feedback
mkdir -p symbolic_feedback
echo "ScrollGlow patch executed for CID 11410 at $(date)" >> "$FEEDBACK_LOG"
echo "📎 Feedback logged at $FEEDBACK_LOG"

echo "🔗 Vault ritual complete. Agent sealed, CID echoed, registry aligned."

