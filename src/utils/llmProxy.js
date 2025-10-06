
const fetch = require("node-fetch");

async function llmComplete(prompt, system = "") {
  const ollamaUrl = process.env.OLLAMA_URL;
  const ollamaModel = process.env.OLLAMA_MODEL || "llama3.1";
  const hfToken = process.env.HF_API_TOKEN;
  const hfModel = process.env.HF_MODEL || "meta-llama/Llama-3.1-8B-Instruct";

  if (ollamaUrl) {
    try {
      const res = await fetch(`${ollamaUrl}/api/generate`, {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ model: ollamaModel, prompt, system, stream: false })
      });
      const data = await res.json();
      return { source: "ollama", text: data.response };
    } catch (e) {
      console.warn("[llm] Ollama failed:", e.message);
    }
  }

  if (hfToken && hfModel) {
    const res = await fetch(`https://api-inference.huggingface.co/models/${hfModel}`, {
      method: "POST",
      headers: {
        "Authorization": `Bearer ${hfToken}`,
        "Content-Type": "application/json"
      },
      body: JSON.stringify({ inputs: prompt, parameters: { max_new_tokens: 256 } })
    });
    const data = await res.json();
    const text = Array.isArray(data) ? data[0]?.generated_text : data.generated_text;
    return { source: "huggingface", text };
  }

  throw new Error("No LLM configured");
}

module.exports = { llmComplete };
