
const fetch = require("node-fetch");

async function fetchSystemd() {
  const url = process.env.MESH_API_URL;
  if (!url) throw new Error("MESH_API_URL not set");
  const res = await fetch(`${url}/api/systemd`);
  if (!res.ok) throw new Error(`systemd fetch failed: ${res.status}`);
  return await res.json();
}

module.exports = { fetchSystemd };
