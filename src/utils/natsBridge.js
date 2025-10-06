
const { connect, StringCodec } = require("nats");
const sc = StringCodec();

async function initNats() {
  const url = process.env.NATS_URL;
  if (!url) {
    console.warn("[nats] NATS_URL not set");
    return null;
  }
  try {
    const nc = await connect({ servers: url, maxReconnectAttempts: -1 });
    console.log("[nats] ✅ connected:", url);
    return nc;
  } catch (e) {
    console.warn("[nats] connection failed:", e.message);
    return null;
  }
}

function subscribeSubjects(nc, subjects, broadcast) {
  subjects.forEach((s) => {
    (async () => {
      const sub = nc.subscribe(s);
      for await (const m of sub) {
        let data;
        try { data = JSON.parse(sc.decode(m.data)); } catch { data = sc.decode(m.data); }
        broadcast({ subject: s, data });
      }
    })();
  });
}

module.exports = { initNats, subscribeSubjects };
