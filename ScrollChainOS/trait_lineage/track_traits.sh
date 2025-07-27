#!/bin/bash
echo "📜 Trait Lineage Logging"
echo "Agent: $1 | Traits: $2 | Origin: $3" >> trait_lineage/lineage.log
echo "Logged at: $(date)"
