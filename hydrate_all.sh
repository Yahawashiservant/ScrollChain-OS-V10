#!/bin/bash
set -e

# ==========================================
# Hydrate ScrollChainOS asset base (safe mode)
# Each script has a 30s timeout to prevent blocking
# Logs everything into logs/hydrate/
# ==========================================

mkdir -p logs/hydrate

run_group () {
  local label="$1"; shift
  echo "🔷 Hydrating group: $label"
  for script in "$@"; do
    if [ -f "$script" ]; then
      echo "▶️  $script"
      timeout 30s bash "$script" > "logs/hydrate/$(basename "$script").log" 2>&1 \
        || echo "⚠️  $script failed or timed out"
    fi
  done
}

# 0) Setup
run_group "setup" \
  "./ritual_activate_scrollchain.sh" \
  "./setup_scrollchainos.sh"

# 1) Protocol / Glyph
run_group "protocol" \
  "./deploy_protocol_trait_stacker.sh" \
  "./glyph_manifest_inspector.sh" \
  "./deploy_glyph_annotation_router.sh" \
  "./glyphcleave.sh" \
  "./glyphloop_safe.sh" \
  "./glyphplot_feedback_engine.sh" \
  "./glyphpulse_ui.sh"

# 2) Scroll cascades / protocols
run_group "scroll-layers" \
  ./scroll_cascade_* \
  ./scroll_protocol_* \
  ./scroll_launcher_*

# 3) Symbolic / Entropy
run_group "symbolic-entropy" \
  "./deploy_symbolic_compression.sh" \
  ./symbolic_cascade_*.sh \
  "./deploy_entropy_decay_observer.sh" \
  "./vault_entropy_score.sh"

# 4) DAO / UI / Vault
run_group "dao-ui-vault" \
  "./deploy_dao_visuals_and_ui.sh" \
  "./deploy_dao_echo_scriber.sh" \
  "./deploy_scrollchain_vault_ui_bundle.sh" \
  "./vault_sync_service.sh" \
  "./vault_bind.sh"

# 5) ScrollChain fuse / indexers
run_group "fuse-indexers" \
  "./scrollchain_fuse_minimal.sh" \
  "./scrollchain_fuse_all.sh" \
  "./deploy_scrollchain_narrative_indexer.sh" \
  "./scrollchain_ui_trigger.sh"

# 6) Market / Dashboards / UI
run_group "market-ui" \
  "./deploy_scrollmarket_complete.sh" \
  "./deploy_live_dashboard_viewer.sh" \
  "./deploy_ui_fusion_exporter.sh" \
  "./deploy_scroll_growth_dashboard.sh"

echo "✅ Hydration pass complete. Logs in logs/hydrate/"
