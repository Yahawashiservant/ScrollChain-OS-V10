#!/bin/bash
# Vault Sync Service - Continuous glyph coherence monitoring
echo "🔄 Vault Sync Service Started - $(date)"
while true; do
    if [ -d "vault_logs" ]; then
        VAULT_COUNT=$(find vault_logs -name "*.log" | wc -l)
        echo "📊 $(date): Monitoring $VAULT_COUNT vault entries"
        
        # Update glyph pulse data every 60 seconds
        if [ -f "glyphplot_feedback_engine.sh" ]; then
            bash glyphplot_feedback_engine.sh > /dev/null 2>&1
        fi
    fi
    sleep 60
done
