#!/bin/bash
# ScrollChain Viewer Ritual for Replit

echo "🔮 Initializing ScrollChain Viewer..."

# Create HTML and JS files
nano ScrollChain-Viewer.html
nano glyph-overlay.js

# Ensure glyphs and voice assets exist
mkdir -p assets/glyphs assets/voice
touch assets/glyphs/glyph-alpha.svg
touch assets/glyphs/glyph-beta.svg
touch assets/glyphs/glyph-gamma.svg
touch assets/voice/glyph-gamma.wav

# Set permissions
chmod -R 755 assets

# Launch server
python3 -m http.server 8080 &

# Confirm launch
echo "✅ Viewer live at: http://localhost:8080/ScrollChain-Viewer.html"
