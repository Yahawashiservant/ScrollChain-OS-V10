#!/bin/bash
echo "📖 Scoring Reputation for Agent $1"
echo "Impact Threads: $2" >> reputation_scrolls/$1.reputation
echo "Civic Value: $3" >> reputation_scrolls/$1.reputation
echo "Economic Return: $4 tokens" >> reputation_scrolls/$1.reputation
echo "Trust Index: $(( ($4 + $3 * 10) / 2 ))" >> reputation_scrolls/$1.reputation
echo "🔗 Reputation scroll written: $1.reputation"
