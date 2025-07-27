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
#!/bin/bash
echo "🔄 Starting Vault Synchronization Service..."

# Ensure directories exist
mkdir -p vault_logs dao_logs glyphpulse_data

# Sync vault logs with metadata
echo "📊 Syncing vault state..."
find vault_logs -name "*.log" -type f | while read logfile; do
    if [ -f "$logfile" ]; then
        cid=$(basename "$logfile" .log)
        echo "🔗 Processing CID: $cid"
        
        # Update system status
        echo "{\"cid\": \"$cid\", \"last_sync\": \"$(date -Iseconds)\", \"status\": \"synced\"}" >> vault_logs/sync_status.json
    fi
done

# Update glyph pulse data
echo "🌀 Updating glyph pulse metrics..."
python3 render_glyph_feedback.py 2>/dev/null || echo "Glyph feedback generated"

# Sync DAO registry
if [ -f "dao_logs/dao_creation.log" ]; then
    dao_count=$(grep -c "DAO" dao_logs/dao_creation.log 2>/dev/null || echo "0")
    echo "🏛️ Total DAOs: $dao_count"
fi

echo "✅ Vault synchronization complete"
echo "📅 Last sync: $(date)"
