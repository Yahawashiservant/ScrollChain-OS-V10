#!/bin/bash
echo "🧵 Binding vault memory threads..."

mkdir -p kernels
cp vault_logs/prediction_echo_206_215.log kernels/prediction_echo_206_215.log

echo "✅ Vault thread binding complete."
