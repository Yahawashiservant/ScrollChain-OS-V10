
#!/bin/bash
set -e

# ==========================================
# ScrollChain Token Redeem Helper
# Usage:
#   ./helpers/redeem_scroll_token.sh <amount> <symbol> "<note>"
# Example:
#   ./helpers/redeem_scroll_token.sh 50000 SCOS "redeem CFO liquidity package"
# ==========================================

if [ $# -lt 3 ]; then
  echo "Usage: $0 <amount> <symbol> \"<note>\""
  exit 1
fi

AMOUNT=$1
SYMBOL=$2
NOTE=$3

echo "♻️ Redeeming $AMOUNT $SYMBOL tokens with note: $NOTE"

# Send redeem request to the ScrollChain mesh via NATS
curl -X POST http://localhost:3000/api/pub/dao.redeem \
  -H "Content-Type: application/json" \
  -d "{
    \"action\": \"redeem_token\",
    \"symbol\": \"$SYMBOL\",
    \"amount\": $AMOUNT,
    \"note\": \"$NOTE\",
    \"timestamp\": $(date +%s)
  }"

echo ""
echo "✅ Redeem request sent to mesh"
