#!/bin/bash

echo "🌸 LEVEL 2 • Trait Bloom Field + CID Interactions"

# Step 1: Create visual scaffold folder
mkdir -p bloom_field cid_layer logs

# Step 2: Bloom Field Renderer
cat <<EOF > bloom_field/trait_bloom_canvas.js
// Trait Bloom Field - Visual Expansion Module
const canvas = document.getElementById("bloomCanvas");
const ctx = canvas.getContext("2d");
let traits = [
  {name: "Resonance", freq: 2.1},
  {name: "Memory Depth", freq: 3.5},
  {name: "Intent Radius", freq: 1.8},
  {name: "Scroll Agility", freq: 4.2}
];
function drawBloom() {
  ctx.clearRect(0, 0, canvas.width, canvas.height);
  let centerX = canvas.width / 2;
  let centerY = canvas.height / 2;
  traits.forEach((trait, i) => {
    let angle = i * (Math.PI / 2);
    let radius = 50 + trait.freq * 20;
    let x = centerX + radius * Math.cos(angle);
    let y = centerY + radius * Math.sin(angle);
    ctx.beginPath();
    ctx.arc(x, y, 12, 0, 2 * Math.PI);
    ctx.fillStyle = "#"+((1<<24)*Math.random()|0).toString(16);
    ctx.fill();
    ctx.font = "12px Arial";
    ctx.fillText(trait.name, x - 20, y - 15);
  });
}
setInterval(drawBloom, 1200);
EOF

# Step 3: CID hover reveal script
cat <<EOF > cid_layer/cid_reveal.js
// CID Reveal Module
document.addEventListener('DOMContentLoaded', () => {
  const hoverZones = document.querySelectorAll('.glyph');
  hoverZones.forEach(zone => {
    zone.addEventListener('mouseover', () => {
      const cidBlock = zone.getAttribute('data-cid');
      alert("CID Lineage: " + cidBlock);
    });
  });
});
EOF

# Step 4: Log deployment
echo "LEVEL 2 deployed at $(date)" >> logs/scroll_deploy.log

# Step 5: Set permissions
chmod +x bloom_field/trait_bloom_canvas.js
chmod +x cid_layer/cid_reveal.js

echo "✅ Trait Bloom Field and CID hover logic active."
