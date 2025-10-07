
const { connect, StringCodec } = require("nats");
const { spawn } = require("child_process");
const sc = StringCodec();

const NATS_URL = process.env.NATS_URL || "nats://demo.nats.io:4222";

function runNpm(dir) {
  return new Promise((resolve, reject) => {
    const proc = spawn('npm', ['install'], { cwd: dir });
    proc.on('close', (code) => {
      if (code === 0) resolve();
      else reject(new Error(`npm install failed with code ${code}`));
    });
  });
}

function startApp(dir, port) {
  const proc = spawn('npm', ['start'], { 
    cwd: dir, 
    detached: true,
    stdio: 'ignore'
  });
  proc.unref();
  return proc.pid;
}

(async () => {
  try {
    const nc = await connect({ servers: NATS_URL });
    console.log("[factory.anything] 🌐 Orchestrator online");

    const sub = nc.subscribe("factory.anything");
    for await (const m of sub) {
      try {
        const req = JSON.parse(sc.decode(m.data) || "{}");
        const query = req.query || req.intent || "Build a simple app";

        console.log(`[factory.anything] 📝 Request: ${query}`);

        // 1. Plan
        const planMsg = await nc.request("factory.plan", 
          sc.encode(JSON.stringify({ query })), { timeout: 10000 });
        const { plan } = JSON.parse(sc.decode(planMsg.data));

        // 2. Scaffold
        const scaffoldMsg = await nc.request("factory.scaffold",
          sc.encode(JSON.stringify({ plan })), { timeout: 10000 });
        const { dir } = JSON.parse(sc.decode(scaffoldMsg.data));

        // 3. Install deps
        console.log(`[factory.anything] 📦 Installing deps...`);
        await runNpm(dir);

        // 4. Start
        console.log(`[factory.anything] 🚀 Starting app...`);
        const pid = startApp(dir, plan.port);

        const url = `https://${process.env.REPL_SLUG}.${process.env.REPL_OWNER}.repl.co`;
        
        m.respond(sc.encode(JSON.stringify({
          ok: true,
          plan,
          dir,
          pid,
          url: `${url} (configure port ${plan.port})`,
          ts: Date.now()
        })));

        console.log(`[factory.anything] ✅ Deployed: ${plan.app_slug} at port ${plan.port}`);
      } catch (e) {
        m.respond(sc.encode(JSON.stringify({ ok: false, error: e.message })));
        console.error(`[factory.anything] ❌ Error:`, e.message);
      }
    }
  } catch (e) {
    console.error("[factory.anything] Failed:", e.message);
  }
})();
