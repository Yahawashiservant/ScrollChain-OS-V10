document.addEventListener("DOMContentLoaded", () => {
  const glyphs = document.querySelectorAll(".glyph");
  glyphs.forEach(glyph => {
    glyph.addEventListener("click", () => {
      alert(`🔮 Trait activated for ${glyph.alt}`);
    });
  });
});
