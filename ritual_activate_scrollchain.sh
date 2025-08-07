#!/bin/bash
echo "🧿 Activating ScrollChain Viewer Ritual..."
sleep 1

# Step 1: Fuse Viewer
echo "🔧 Fusing glyph overlays, trait carousels, and entropy graphs..."
touch index.html
cat > index.html <<EOF
$(cat ScrollChain_Meta.json | jq -r '.viewer_html')
EOF

# Step 2: Launch Server
echo "🌐 Launching sacred port 8080..."
python3 -m http.server 8080 &

# Step 3: Confirm
sleep 2
echo "✅ Viewer live at: http://localhost:8080"

