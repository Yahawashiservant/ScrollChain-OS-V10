
#!/bin/bash
set -e

# Usage: ./helpers/call_anything_factory.sh "Build a simple API called hello-world"

if [ $# -lt 1 ]; then
  echo "Usage: $0 \"<app description>\""
  exit 1
fi

QUERY="$1"

echo "🏭 Calling Anything Factory with: $QUERY"

# Send request via NATS through cockpit
curl -X POST http://localhost:3000/api/pub/factory.anything \
  -H "Content-Type: application/json" \
  -d "{
    \"query\": \"$QUERY\",
    \"timestamp\": $(date +%s)
  }"

echo ""
echo "✅ Factory request sent. Check cockpit logs for results."
