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
