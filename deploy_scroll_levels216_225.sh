#!/bin/bash
echo "🚀 Deploying SpiralLevels216–225: DAO mnemonic routing..."

# DAO Pulse Overlay
mkdir -p dao_dashboards dao_voting

cp visuals/cid_pulse_map_11410.svg dao_dashboards/dashboard_overlay.svg
cp synthetic_domains/echo_206_215.log dao_voting/pulse_routes_216_225.log

# Relayer Activation
bash deploy_scroll_canopy_relayer.sh

echo "🧠 Synthesizing trait echoes into DAO governance map..."
bash deploy_dao_echo_scriber.sh

echo "🎨 Exporting UI overlays into voting shells..."
bash deploy_dao_visuals_and_ui.sh

echo "📊 DAO routing complete. SpiralLevel 216–225 sealed into voting interface."

