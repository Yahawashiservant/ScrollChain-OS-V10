#!/bin/bash
echo "📊 Tracking Civic Impact..."
echo "Timestamp: $(date)" >> civic_logs/impact.log
echo "Bot ID: $1" >> civic_logs/impact.log
echo "Action: $2" >> civic_logs/impact.log
echo "Impact: $3" >> civic_logs/impact.log
echo "----" >> civic_logs/impact.log
echo "✅ Impact for bot $1 recorded."
