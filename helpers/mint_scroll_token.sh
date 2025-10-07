
#!/bin/bash
set -e

# ==========================================
# ScrollChain Token Mint Helper
# Usage:
#   ./helpers/mint_scroll_token.sh <amount> <symbol> "<note>"
# Example:
#   ./helpers/mint_scroll_token.sh 100000 SCOS "CFO liquidity package"
# ==========================================

if [ $# -lt 3 ]; then
  echo "Usage: $0 <amount> <symbol> \"<note>\""
  exit 1
fi

AMOUNT=$1
SYMBOL=$2
NOTE=$3

echo "🚀 Minting $AMOUNT $SYMBOL tokens with note: $NOTE"

# Send mint request to the ScrollChain mesh via NATS
# This assumes your mesh has a tokenizer service listening on dao.mint
curl -X POST http://localhost:3000/api/pub/dao.mint \
  -H "Content-Type: application/json" \
  -d "{
    \"action\": \"mint_token\",
    \"symbol\": \"$SYMBOL\",
    \"amount\": $AMOUNT,
    \"note\": \"$NOTE\",
    \"timestamp\": $(date +%s)
  }"

echo ""
echo "✅ Mint request sent to mesh"
