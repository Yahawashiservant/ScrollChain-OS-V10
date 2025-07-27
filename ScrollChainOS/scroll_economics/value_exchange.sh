#!/bin/bash
echo "💱 ScrollChain Value Exchange"
echo "Timestamp: $(date)" >> scroll_economics/economics.log
echo "Agent: $1" >> scroll_economics/economics.log
echo "Exchange Type: $2" >> scroll_economics/economics.log
echo "Value: $3 tokens" >> scroll_economics/economics.log
echo "🧾 Recorded agent $1 exchange of $3 tokens via $2"
