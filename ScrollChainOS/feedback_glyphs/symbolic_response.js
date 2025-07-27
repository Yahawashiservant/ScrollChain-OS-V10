// Symbolic Feedback Engine
document.addEventListener("keydown", e => {
  const glyphMap = {
    "1": "🌀 evolve",
    "2": "🌸 bloom",
    "3": "🔥 deploy",
    "4": "📊 pulse",
    "5": "🔈 speak"
  };
  if (glyphMap[e.key]) {
    alert("Glyph Activated: " + glyphMap[e.key]);
  }
});
