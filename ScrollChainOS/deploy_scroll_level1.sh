#!/bin/bash

echo "🔧 ScrollChainOS: LEVEL 1 Activation - Glyph Canvas Orbit"

# Create structure
mkdir -p ui_canvas metadata_vault rentals logs visuals agents traits

# Canvas renderer scaffold
cat <<EOF > ui_canvas/glyph_orbit_canvas.js
// Agent Glyph Orbit Canvas
const canvas = document.getElementById("orbitCanvas");
const ctx = canvas.getContext("2d");
// Simple ring renderer with pulsing traits
function drawOrbit() {
  ctx.clearRect(0, 0, canvas.width, canvas.height);
  const centerX = canvas.width / 2;
  const centerY = canvas.height / 2;
  for (let i = 0; i < 8; i++) {
    let angle = i * (Math.PI / 4);
    let x = centerX + 100 * Math.cos(angle);
    let y = centerY + 100 * Math.sin(angle);
    ctx.beginPath();
    ctx.arc(x, y, 10, 0, 2 * Math.PI);
    ctx.fillStyle = "#"+((1<<24)*Math.random()|0).toString(16);
    ctx.fill();
  }
}
setInterval(drawOrbit, 1500);
EOF

# Mint config template
cat <<EOF > metadata_vault/mint_template.cid
agent_id=
creator_uid=
origin_timestamp=
trait_stack_order=
novelty_score=
rental_lineage=[]
discovery_threads=[]
EOF

# Log deployment
echo "Level 1 structures seeded at $(date)" >> logs/scroll_deploy.log

# Permissions
chmod +x ui_canvas/glyph_orbit_canvas.js

echo "✅ Glyph Orbit Canvas ready. Mint template scaffolded."
