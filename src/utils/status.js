
function statusReport(mesh, subjects) {
  return {
    viewer: "ScrollChain Cockpit",
    nats_connected: !!mesh,
    nats_url: process.env.NATS_URL || null,
    llm: {
      ollama: process.env.OLLAMA_URL ? process.env.OLLAMA_MODEL : null,
      huggingface: process.env.HF_MODEL || null
    },
    mesh_api: process.env.MESH_API_URL || null,
    subjects,
    time: new Date().toISOString()
  };
}

module.exports = { statusReport };
