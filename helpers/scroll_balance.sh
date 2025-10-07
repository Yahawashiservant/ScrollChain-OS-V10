
#!/bin/bash
set -e

# ==========================================
# ScrollChain Balance Query Helper
# Usage:
#   ./helpers/scroll_balance.sh <symbol> [address]
# Example:
#   ./helpers/scroll_balance.sh SCOS
#   ./helpers/scroll_balance.sh SCOS 0xabc123...
# ==========================================

SYMBOL=${1:-SCOS}
ADDRESS=${2:-default}

echo "📊 Querying balance for $SYMBOL (address: $ADDRESS)"

# Query balance via mesh
curl -X POST http://localhost:3000/api/pub/dao.balance \
  -H "Content-Type: application/json" \
  -d "{
    \"action\": \"query_balance\",
    \"symbol\": \"$SYMBOL\",
    \"address\": \"$ADDRESS\",
    \"timestamp\": $(date +%s)
  }"

echo ""
