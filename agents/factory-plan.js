
const { connect, StringCodec } = require("nats");
const sc = StringCodec();

const NATS_URL = process.env.NATS_URL || "nats://demo.nats.io:4222";

// Simple template-based planner (no LLM required for demo)
function generatePlan(query) {
  const slug = query.toLowerCase()
    .replace(/[^a-z0-9\s-]/g, '')
    .replace(/\s+/g, '-')
    .substring(0, 30) || 'app-' + Date.now();

  // Detect intent
  const isAPI = /api|backend|fastapi|flask/i.test(query);
  const template = isAPI ? 'api-express-min' : 'web-static-min';
  const port = isAPI ? 8000 : 5173;

  return {
    app_slug: slug,
    template,
    port,
    routes: [{ path: "/", kind: isAPI ? "api" : "page" }],
    notes: `Generated from: ${query.substring(0, 50)}`
  };
}

(async () => {
  try {
    const nc = await connect({ servers: NATS_URL });
    console.log("[factory.plan] 🧠 Planning agent online");

    const sub = nc.subscribe("factory.plan");
    for await (const m of sub) {
      try {
        const req = JSON.parse(sc.decode(m.data) || "{}");
        const query = req.query || req.intent || "Build a simple web app";
        
        const plan = generatePlan(query);
        m.respond(sc.encode(JSON.stringify({ ok: true, plan, ts: Date.now() })));
        
        console.log(`[factory.plan] ✓ Planned: ${plan.app_slug} (${plan.template})`);
      } catch (e) {
        m.respond(sc.encode(JSON.stringify({ ok: false, error: e.message })));
      }
    }
  } catch (e) {
    console.error("[factory.plan] Failed to connect:", e.message);
  }
})();
