// ScrollChain StoryBlock Module
const stories = [
  {bot_id: "glyph01", action: "solved dispute in DAO", impact: "🫱🫲 social consensus"},
  {bot_id: "glyph07", action: "predicted supply chain break", impact: "📦 saved 0k"},
  {bot_id: "glyph03", action: "taught encryption to school district", impact: "🧠 education uplift"}
];
function renderStories() {
  const container = document.getElementById("storyScroll");
  container.innerHTML = "";
  stories.forEach(s => {
    const block = document.createElement("div");
    block.innerHTML = ;
    block.style.marginBottom = "10px";
    container.appendChild(block);
  });
}
setInterval(renderStories, 3000);
