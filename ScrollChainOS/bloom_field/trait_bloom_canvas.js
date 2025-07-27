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
