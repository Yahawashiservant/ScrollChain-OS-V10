#!/bin/bash
echo "🌐 Deploying SpiralLevels226–235: Trait-threaded overlays and subDAO routing..."

# Fuse UI overlays with symbolic feedback
bash deploy_symbolic_ui_binder.sh
bash deploy_ui_fusion_exporter.sh

# Route feedback glyphs into DAO layer
cp visuals/cid_pulse_map_11410.svg dao_dashboards/overlay_226_235.svg
cp synthetic_domains/echo_206_215.log dao_voting/echo_226_235.log

echo "🗳️ DAO routing updated with SpiralLevel glyph overlays..."
