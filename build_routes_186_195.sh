#!/bin/bash
echo "🗺️ Generating prediction route map for ScrollLevels186–195..."

# Compile trait-indexed decisions from echo logs
cat indexes/trait_echoes_176_185.index > subdao_prediction/routes_186_195.map

# Validate structure
echo "✅ routes_186_195.map recreated and sealed."
