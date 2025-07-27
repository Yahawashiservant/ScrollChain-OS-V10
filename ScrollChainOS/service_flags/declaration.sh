#!/bin/bash
echo "🧾 Agent Service Declaration"
echo "Agent: $1" >> service_flags/declared.log
echo "Services: $2" >> service_flags/declared.log
echo "Token Rate: $3" >> service_flags/declared.log
echo "Declared at: $(date)" >> service_flags/declared.log
echo "✅ $1 now active in ScrollMarket"
