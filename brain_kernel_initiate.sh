#!/bin/bash
echo "🧠 Activating ScrollKernel Sovereignty..."

# Bind Vault Memory Threads
bash vault_bind.sh

# Initialize Agents & Resonance Modules
echo "🔁 Deploying scroll agents across app domains..."
bash rebuild_scroll_agents.sh

echo "🎚️ Calibrating trait resonance protocols..."
cp trait_resonance/trait_profiles.json kernels/trait_profiles.json
cp trait_resonance/resonance_matrix.csv kernels/resonance_matrix.csv

# Route Predictions & Mnemonics
echo "🪞 Routing prediction maps to synthetic domains..."
cp vault_logs/prediction_echo_206_215.log synthetic_domains/echo_206_215.log

echo "🔗 Infusing mnemonic CID feedback into RAG bots..."
cp visuals/cid_pulse_map_11410.svg rag_bots/cid_stream_11410.svg

# Fuse entropy thread observer
echo "🧪 Threading entropy decay metrics..."
bash deploy_entropy_decay_observer.sh

# Final pulse
echo "✅ ScrollKernel Sovereignty initialized. All app domains now agent-aware & trait-indexed."
