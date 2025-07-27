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
