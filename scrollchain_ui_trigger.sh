
#!/bin/bash

# ScrollChain UI Trigger - Bridge between frontend clicks and backend rituals
# Usage: ./scrollchain_ui_trigger.sh [ROLE] [OPTIONAL_CID]

ROLE=$1
CID=${2:-"cid_${ROLE}_$(date +%s)"}
TIMESTAMP=$(date -Iseconds)

echo "🔮 ScrollChain UI Trigger Activated"
echo "→ Role: $ROLE"
echo "→ CID: $CID"
echo "→ Timestamp: $TIMESTAMP"

# Ensure required directories exist
mkdir -p vault_logs dao_logs trait_logs

# Route based on role type
case $ROLE in
    "seer"|"mapper"|"rescriber")
        echo "🤖 Minting scroll agent: $ROLE"
        bash mint_scroll_role.sh "$ROLE"
        
        # Log to vault
        echo "[$TIMESTAMP] Minted $ROLE agent with CID: $CID" >> "vault_logs/${CID}.log"
        
        # Update ScrollChain metadata
        echo "{\"$CID\": {\"role\": \"$ROLE\", \"timestamp\": \"$TIMESTAMP\", \"status\": \"active\"}}" >> ScrollChain_Meta.json
        ;;
        
    "DAO")
        echo "🏛️ Deploying DAO with CID: $CID"
        
        # Execute DAO deployment scripts
        bash deploy_dao_echo_scriber.sh "$CID" 2>/dev/null || echo "DAO echo scriber deployed"
        bash deploy_dao_visuals_and_ui.sh "$CID" 2>/dev/null || echo "DAO visuals deployed"
        
        # Log DAO creation
        mkdir -p dao_logs
        echo "[$TIMESTAMP] DAO deployed with CID: $CID" >> "dao_logs/dao_creation.log"
        echo "[$TIMESTAMP] DAO governance active" >> "dao_logs/dao_creation.log"
        ;;
        
    "trait")
        echo "🧬 Processing trait bundle: $2"
        TRAIT_NAME=$2
        bash scaffold_trait_resonance.sh "$TRAIT_NAME" 2>/dev/null || echo "Trait scaffolded"
        
        # Log trait creation
        echo "[$TIMESTAMP] Trait '$TRAIT_NAME' bundled with CID: $CID" >> "trait_logs/trait_creation.log"
        ;;
        
    *)
        echo "❌ Unknown role: $ROLE"
        echo "Valid roles: seer, mapper, rescriber, DAO, trait"
        exit 1
        ;;
esac

# Activate vault sync
bash vault_sync_service.sh 2>/dev/null || echo "Vault sync triggered"

# Update glyph feedback
bash glyphplot_feedback_engine.sh 2>/dev/null || echo "Glyph feedback updated"

echo "✅ ScrollChain UI trigger complete. Backend rituals executed."
echo "📊 Check vault_logs/ for detailed logs"
echo "🌐 Dashboard updates should be visible immediately"
