// server.js — Cockpit server: NL -> NATS, live events via SSE

const express = require("express");
const { connect } = require("nats");

const app = express();
app.use(express.static("public"));
app.use(express.text({ type: "*/*" }));

let latestMeshStatus = null;
let eventsBuffer = [];

// Connect to NATS and subscribe to mesh.status + mesh.event
(async () => {
  try {
    const url = process.env.NATS_URL || "nats://127.0.0.1:4222";
    const nc = await connect({ servers: url });
    console.log(`✅ Connected to NATS at ${url}`);

    // status
    (async () => {
      for await (const m of nc.subscribe("mesh.status")) {
        latestMeshStatus = m.data.toString();
      }
    })();

    // events stream
    (async () => {
      for await (const m of nc.subscribe("mesh.event")) {
        const evt = m.data.toString();
        eventsBuffer.push(evt);
        if (eventsBuffer.length > 200) eventsBuffer.shift();
      }
    })();

    // NL endpoint -> publish to mesh.nlp.command
    app.post("/api/nlp", async (req, res) => {
      const text = (req.body || "").toString().trim();
      if (!text) return res.status(400).send("empty");
      await nc.publish("mesh.nlp.command", Buffer.from(text));
      res.json({ ok: true, sent: text });
    });

    // SSE endpoint: status + events
    app.get("/events", (req, res) => {
      res.setHeader("Content-Type", "text/event-stream");
      res.setHeader("Cache-Control", "no-cache");
      res.setHeader("Connection", "keep-alive");
      res.flushHeaders();

      const tick = setInterval(() => {
        if (latestMeshStatus) res.write(`event: status\ndata: ${latestMeshStatus}\n\n`);
        while (eventsBuffer.length) {
          const evt = eventsBuffer.shift();
          res.write(`event: mesh\ndata: ${evt}\n\n`);
        }
      }, 1000);

      req.on("close", () => clearInterval(tick));
    });

    // Health
    app.get("/health", (req, res) => res.send("OK"));

    const PORT = process.env.PORT || 3000;
    app.listen(PORT, () => console.log(`🚀 Cockpit on http://localhost:${PORT}`));
  } catch (err) {
    console.error("❌ NATS connect failed:", err);
  }
})();
