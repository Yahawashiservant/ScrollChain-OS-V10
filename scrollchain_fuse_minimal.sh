#!/bin/bash
# 🜏 Minimal ScrollChain Viewer Ritual — No jq, no python

echo "🧿 Fusing ScrollChain Viewer..."

# Step 1: Create index.html manually
cat > index.html <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>ScrollChain Viewer</title>
  <link rel="stylesheet" href="live_dashboard_viewer/viewer.css" />
  <script src="glyph_data/glyph_overlay.js" defer></script>
  <script src="live_dashboard/trait_carousel.js" defer></script>
  <script src="glyph_data/entropy_graph.js" defer></script>
  <script src="glyph_data/voice_synthesis.js" defer></script>
</head>
<body>
  <div id="glyph-container"></div>
  <div id="trait-carousel"></div>
  <canvas id="entropy-canvas"></canvas>
  <button onclick="activateVoice()">🔊 Narrate Glyph</button>
</body>
</html>
EOF

echo "✅ index.html created."

# Step 2: Confirm file exists
ls -l index.html
