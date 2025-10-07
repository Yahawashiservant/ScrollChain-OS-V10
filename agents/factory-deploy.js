// Constants
const { spawn } = require('child_process');
const { connect } = require('nats');
const sc = require('sc');

const NATS_URL = process.env.NATS_URL || 'nats://localhost:4222';

// Helper function to run npm commands
async function runNpm(dir) {
  return new Promise((resolve, reject) => {
    const proc = spawn('npm', ['install'], { cwd: dir });
    proc.stdout.on('data', (data) => {
      console.log(`[npm install] ${data}`);
    });
    proc.stderr.on('data', (data) => {
      console.error(`[npm install] ${data}`);
    });
    proc.on('close', (code) => {
      if (code === 0) {
        resolve();
      } else {
        reject(new Error(`npm install failed with code ${code}`));
      }
    });
  });
}

// Function to start the application
function startApp(dir, port) {
  const proc = spawn('npm', ['start'], { 
    cwd: dir, 
    detached: true,
    stdio: 'inherit'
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
        const planData = JSON.parse(sc.decode(planMsg.data));
        if (!planData.ok) throw new Error(planData.error || "Planning failed");
        const { plan } = planData;

        // 2. Scaffold
        const scaffoldMsg = await nc.request("factory.scaffold",
          sc.encode(JSON.stringify({ plan })), { timeout: 10000 });
        const scaffoldData = JSON.parse(sc.decode(scaffoldMsg.data));
        if (!scaffoldData.ok) throw new Error(scaffoldData.error || "Scaffold failed");
        const { dir } = scaffoldData;

        // 3. Install deps
        console.log(`[factory.anything] 📦 Installing deps...`);
        await runNpm(dir);

        // 4. Start
        console.log(`[factory.anything] 🚀 Starting app on port ${plan.ports[0]}...`);
        const pid = startApp(dir, plan.ports[0]);

        const url = `https://${process.env.REPL_SLUG}.${process.env.REPL_OWNER}.repl.co`;

        m.respond(sc.encode(JSON.stringify({
          ok: true,
          plan,
          dir,
          deploy: { pid, port: plan.ports[0], url },
          ts: Date.now()
        })));

        console.log(`[factory.anything] ✅ Deployed at ${url}`);
      } catch (e) {
        console.error(`[factory.anything] ❌ Error: ${e.message}`);
        try {
          m.respond(sc.encode(JSON.stringify({ ok: false, error: e.message })));
        } catch (e2) {
          console.error(`[factory.anything] ❌ Error responding: ${e2.message}`);
        }
      }
    }
  } catch (e) {
    console.error(`[factory.anything] ❌ NATS connection error: ${e.message}`);
  }
})();