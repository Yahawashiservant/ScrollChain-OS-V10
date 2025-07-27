#!/bin/bash
echo "🌌 Executing Symbolic Compression + SubDAO Routing for SCROLL-11410"

# Compress mnemonic glyph traits
./deploy_symbolic_compression.sh

# Route predictions and echo feedback
./subdao_prediction.sh

echo "✅ Full symbolic cascade complete for SCROLL-11410"
