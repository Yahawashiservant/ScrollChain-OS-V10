const express = require("express");
const cors = require("cors");
const WebSocket = require("ws");
const path = require("path"); // Import path module
const { initNats, subscribeSubjects } = require("./utils/natsBridge");
const { llmComplete } = require("./utils/llmProxy");
const { fetchSystemd } = require("./utils/meshSystemd");
const { statusReport } = require("./utils/status");

const PORT = process.env.PORT || 3000;

(async () => {
  const app = express();
  app.use(cors());
  app.use(express.json({ limit: "1mb" }));
  app.use(express.static(path.join(__dirname, '../public')));

  // Neural Cockpit Dashboard
  app.get('/neural', (req, res) => {
    res.sendFile(path.join(__dirname, '../public/neural_cockpit.html'));
  });

  const server = app.listen(PORT, "0.0.0.0", () => {
    console.log(`[server] 🚀 Cockpit online at :${PORT}`);
  });

  // WebSocket
  const wss = new WebSocket.Server({ 
    server, 
    path: "/ws",
    perMessageDeflate: false
  });
  const clients = new Set();

  function broadcast(obj) {
    const msg = JSON.stringify(obj);
    clients.forEach((c) => {
      if (c.readyState === WebSocket.OPEN) {
        try {
          c.send(msg);
        } catch (e) {
          console.error('[WS] Broadcast error:', e.message);
        }
      }
    });
  }

  wss.on('connection', (ws, req) => {
    console.log('[WS] Client connected from', req.socket.remoteAddress);
    clients.add(ws);

    ws.on('error', (err) => {
      console.error('[WS] WebSocket error:', err.message);
    });

    ws.on('close', () => {
      console.log('[WS] Client disconnected');
      clients.delete(ws);
    });

    // Send initial status
    ws.send(JSON.stringify({ subject: 'system.connected', data: { timestamp: Date.now() } }));
  });

  // NATS
  const mesh = await initNats();
  const subjects = [
    "market.>", "dao.>", "vault.>", "mint.>",
    "nlm.response", "mesh.status", "agent.>",
    "youtube.new.video", "social.>", "community.>"
  ];
  if (mesh) subscribeSubjects(mesh, subjects, broadcast);

  // Routes
  app.get("/api/status/verticals", async (req, res) => {
    const fs = require('fs');
    const statusPath = path.join(__dirname, '../vertical_status.json');

    if (fs.existsSync(statusPath)) {
      const data = fs.readFileSync(statusPath, 'utf-8');
      res.setHeader('Content-Type', 'application/json');
      res.send(data);
    } else {
      res.json([]);
    }
  });

  app.get("/api/status", (_req, res) => res.json(statusReport(mesh, subjects)));


  app.get("/api/systemd", async (_req, res) => {
    try { res.json(await fetchSystemd()); }
    catch (e) { res.status(500).json({ error: e.message }); }
  });

  app.post("/api/pub/:subject", async (req, res) => {
    const subj = req.params.subject;
    const payload = req.body || {};
    if (mesh) await mesh.publish(subj, JSON.stringify(payload));
    broadcast({ subject: subj, data: payload });
    res.json({ ok: true, subject: subj });
  });

  app.post("/api/llm/complete", async (req, res) => {
    const { prompt, system } = req.body || {};
    if (!prompt) return res.status(400).json({ error: "prompt required" });
    try {
      const out = await llmComplete(prompt, system);
      if (mesh) await mesh.publish("nlm.response", JSON.stringify({ ...out, ts: Date.now() }));
      res.json(out);
    } catch (e) { res.status(500).json({ error: e.message }); }
  });

  app.get("/api/agents/activity", async (_req, res) => {
    try {
      const exec = require("child_process").exec;
      exec("bash -c 'find . -name \"*.sh\" -type f -exec grep -l \"Agent\\|CID\\|agent\" {} \\; | head -20'", (err, stdout) => {
        const agents = stdout.trim().split("\n").filter(Boolean);
        res.json({ agents, timestamp: new Date().toISOString() });
      });
    } catch (e) { res.status(500).json({ error: e.message }); }
  });

  app.get("/api/logs", (_req, res) => {
    const fs = require("fs");
    const path = require("path");
    const date = new Date().toISOString().slice(0, 10);
    const logFile = path.join(__dirname, "../logs", `mesh-${date}.log`);

    if (!fs.existsSync(logFile)) {
      return res.json({ entries: [] });
    }

    const N = parseInt(_req.query.n || "100", 10);
    const lines = fs.readFileSync(logFile, "utf-8").trim().split("\n");
    const tail = lines.slice(-N).map(l => {
      try { return JSON.parse(l); } catch { return { raw: l }; }
    });

    res.json({ entries: tail });
  });
})();