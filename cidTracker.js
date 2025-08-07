document.addEventListener('DOMContentLoaded', () => {
  const events = [
    { type: 'Trait minted', cid: 'cid_seer_agent_20250127_041523', weight: 8.7 },
    { type: 'Agent deployed', cid: 'cid_mapper_agent_20250127_041015', weight: 7.2 },
    { type: 'DAO proposal', cid: 'cid_proposal_20250127_040508', weight: 9.1 }
  ];
  const container = document.createElement('div');
  container.id = 'cid-overlay';
  container.style.position = 'fixed';
  container.style.bottom = '10px';
  container.style.right = '10px';
  container.style.background = '#111';
  container.style.color = '#0ff';
  container.style.padding = '12px';
  container.style.borderRadius = '8px';
  container.style.fontFamily = 'monospace';
  container.innerHTML = '<strong>🧿 CID Tracker</strong><br>' + events.map(e =>
    `${e.type}: <span style="color:#fff">${e.cid}</span> (Weight: ${e.weight})`
  ).join('<br>');
  document.body.appendChild(container);
});
