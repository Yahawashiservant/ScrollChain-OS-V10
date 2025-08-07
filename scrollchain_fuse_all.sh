#!/bin/bash
# 🜏 ScrollChain Sovereign Deployment Ritual
# Nano-formatted execution to fuse Viewer, overlays, scroll levels, and symbolic feedback

echo "🔥 Setting homepage..."
mv ScrollChain-Viewer.html index.html || echo "Viewer already set."

echo "🧠 Activating ScrollChain core..."
bash ritual_activate_scrollchain.sh

echo "📜 Deploying scroll levels..."
for script in deploy_scroll_levels*.sh; do
  bash "$script"
done

echo "🧬 Binding trait overlays and mnemonic narrators..."
bash deploy_memory_trait_bundler.sh
bash deploy_mnemonic_commit_sealer.sh
bash deploy_protocol_trait_stacker.sh

echo "🏛️ Deploying DAO dashboards and visuals..."
bash deploy_dao_dashboards.sh
bash deploy_dao_visuals_and_ui.sh
bash deploy_dao_echo_scriber.sh

echo "🛒 Deploying ScrollMarket and CID analytics..."
bash deploy_market_scrolls.sh
bash deploy_cid_api_and_layers.sh
bash deploy_scrollchain_narrative_indexer.sh

echo "🌀 Activating symbolic feedback and compression..."
bash symbolic_feedback/symbolic_compression.sh
bash symbolic_feedback/symbolic_ui_binder.sh

echo "🔐 Fusing final vault UI..."
bash deploy_scrollchain_final_fuse.sh
bash deploy_scrollchain_vault_ui_bundle.sh

echo "🚀 Restarting server..."
kill $(lsof -t -i:8080) 2>/dev/null || echo "No server to kill."
python3 -m http.server 8080 &

echo "✅ ScrollChain Viewer fully deployed and sovereign."

#!/bin/bash
echo "🧿 Activating ScrollChain Core..."
bash ritual_activate_scrollchain.sh

echo "🔁 Deploying Scroll Levels and Glyph Feedback..."
for script in deploy_scroll_levels*sh; do
  echo "⚡ Running $script"
  bash "$script"
done

echo "🧬 Fusing Vault UI Bundle..."
bash deploy_scrollchain_vault_ui_bundle.sh

echo "🌐 Deploying ScrollMarket Interface..."
bash deploy_scrollmarket_complete.sh

echo "🎭 Binding Symbolic UI Layers..."
bash deploy_symbolic_ui_binder.sh
bash deploy_symbolic_compression.sh

echo "📊 Launching DAO Dashboards..."
bash deploy_dao_visuals_and_ui.sh
bash deploy_dao_echo_scriber.sh

echo "🔮 Final Fuse Ritual..."
bash deploy_scrollchain_final_fuse.sh

echo "✅ ScrollChain Ritual Complete."
