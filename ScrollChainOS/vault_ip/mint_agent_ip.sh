#!/bin/bash
echo "🧬 Minting ScrollChain Agent IP Metadata..."

echo "agent_id=$1" > metadata_vault/$1.cid
echo "creator_uid=keith_whitfield" >> metadata_vault/$1.cid
echo "origin_timestamp=$(date)" >> metadata_vault/$1.cid
echo "trait_stack_order=randomized" >> metadata_vault/$1.cid
echo "novelty_score=$((RANDOM % 100))" >> metadata_vault/$1.cid
echo "rental_lineage=[]" >> metadata_vault/$1.cid
echo "discovery_threads=[]" >> metadata_vault/$1.cid

echo "✅ Minted: metadata_vault/$1.cid"
