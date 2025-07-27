
#!/bin/bash

# 🌐 ScrollMarket Trait Mint with Scroll Roles - Enhanced Version

ROLE_CHOICES=("Seer" "Mapper" "Rescriber" "Oracle" "Weaver" "Guardian")
echo "🧿 Choose agent role:"
select ROLE in "${ROLE_CHOICES[@]}"; do
  if [[ -n "$ROLE" ]]; then
    echo "🔹 Role selected: $ROLE"
    break
  else
    echo "⚠️ Invalid selection"
  fi
done

TIMESTAMP=$(date +%Y%m%d_%H%M%S)
CID="cid_${ROLE,,}_agent_scroll_${TIMESTAMP}"
DECAY_WEIGHT=$(echo "scale=2; 10 - $(date +%S)/6" | bc 2>/dev/null || echo "8.88")
VAULT_PATH="vault_logs/${CID}.log"

# Ensure directories exist
mkdir -p vault_logs

# 🧠 Write trait vault log
echo "🧬 [$TIMESTAMP] Minted ScrollChain agent of type '$ROLE'" > "$VAULT_PATH"
echo "🔺 CID: $CID" >> "$VAULT_PATH"
echo "🌀 Decay-weighted pricing: $DECAY_WEIGHT ETH" >> "$VAULT_PATH"
echo "🎯 Traits: Enhanced ${ROLE} capabilities" >> "$VAULT_PATH"
echo "📊 Performance Score: $(echo "scale=1; 7 + $RANDOM % 30 / 10" | bc 2>/dev/null || echo "9.2")" >> "$VAULT_PATH"

# 📜 Append to trait_lineage.log
echo "🌱 [$TIMESTAMP] Minted $ROLE scroll agent CID: $CID @ weight $DECAY_WEIGHT ETH" >> trait_lineage.log

# 🔐 Graft to ScrollChain_Meta.json
cat >> ScrollChain_Meta.json << EOF
{
  "$CID": {
    "role": "$ROLE",
    "vault_path": "$VAULT_PATH",
    "decay_weight": "$DECAY_WEIGHT",
    "annotated": true,
    "timestamp": "$TIMESTAMP",
    "marketplace_ready": true
  }
}
EOF

# 🌐 Add to marketplace tracking
echo "$ROLE,$CID,$DECAY_WEIGHT,$TIMESTAMP" >> marketplace_agents.csv

echo "✅ Trait minted: $CID | Role: $ROLE | Vault: $VAULT_PATH"
echo "🔗 Agent ready for ScrollMarket deployment"
echo "🚀 Run 'python main.py' and visit /market to see your agent"

# Optional: Auto-launch market
read -p "🌟 Launch ScrollMarket now? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🚀 Launching ScrollMarket..."
    python main.py &
    echo "📱 Visit http://localhost:5000/market"
fi
