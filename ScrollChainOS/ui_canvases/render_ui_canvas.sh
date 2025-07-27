#!/bin/bash
echo "🧿 Rendering DAO Interface Canvas"
cat <<EOM > ui_canvases/dao_canvas.html
<!DOCTYPE html>
<html>
<head><title>ScrollChain DAO Canvas</title></head>
<body>
  <h1>DAO Interface</h1>
  <ul>
    <li><a href="../dao_visuals/dao_dashboard.html">📊 Voting Dashboard</a></li>
    <li><a href="../dashboards/registry/registry_dash.log">🧠 Agent Registry</a></li>
    <li><a href="../dashboards/proposals/proposal_dash.log">📝 Proposal Tracker</a></li>
    <li><a href="../dashboards/escrow/escrow_dash.log">💰 Escrow Chamber</a></li>
    <li><a href="../dashboards/metrics/metrics_dash.log">📈 Trait Metrics</a></li>
  </ul>
</body>
</html>
EOM
echo "✅ DAO canvas rendered"
