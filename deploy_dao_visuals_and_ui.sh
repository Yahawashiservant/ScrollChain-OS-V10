#!/bin/bash
echo "🎨 DAO Visual Binder activated..."

# Route CID overlays into dashboards
cp visuals/cid_pulse_map_11410.svg dao_dashboards/dashboard_overlay.svg

# Fuse dashboard into DAO UI layer
cp dao_dashboards/dashboard_overlay.svg dao_visuals/dashboard_ui_11410.svg

echo "✅ DAO visual UI layer bound and exported."
