#!/bin/bash
echo "🎴 Minting TraitBundle NFT"
echo "Bundle ID: traitNFT_$RANDOM" >> trait_nft/trait_bundle.log
echo "Trait Stack: $1" >> trait_nft/trait_bundle.log
echo "Agent Lineage: $2" >> trait_nft/trait_bundle.log
echo "Utility Profile: $3" >> trait_nft/trait_bundle.log
echo "Minted at: $(date)" >> trait_nft/trait_bundle.log
echo "🪙 TraitBundle minted successfully."
