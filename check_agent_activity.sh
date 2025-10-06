
#!/bin/bash
echo "🤖 ScrollChain Agent Activity Monitor"
echo "======================================="
echo ""

# Check recent agent executions
echo "📡 Recent Agent Executions:"
find . -name "*.log" -type f -mmin -60 -exec echo "  → {}" \; 2>/dev/null | head -10

echo ""
echo "🔄 Active Agent Scripts:"
find ScrollChainOS/agents -name "*.sh" -type f -exec bash -c 'echo "  ✓ $(basename {})"' \; 2>/dev/null

echo ""
echo "📊 Agent Registry Status:"
if [ -f "dao_logs/dao_registry.json" ]; then
  echo "  ✓ Registry found"
  jq -r '.agents[]? | "  → \(.name): \(.status)"' dao_logs/dao_registry.json 2>/dev/null || echo "  → No agents registered"
else
  echo "  ⚠️ Registry not found"
fi

echo ""
echo "🌀 Running Ritual Activations:"
bash ScrollChainOS/ritual_activate_scrollchain.sh

echo ""
echo "✅ Agent Activity Check Complete"
