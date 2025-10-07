const { connect } = require('nats');
const { v4: uuid } = require('uuid');

const VERTICAL = 'compliance';
const SUBJECT = `mesh.vertical.${VERTICAL}.query`;

(async () => {
  const nc = await connect({ servers: process.env.NATS_URL });
  console.log(`🧠 ${VERTICAL.toUpperCase()} agent connected → ${SUBJECT}`);

  const sub = nc.subscribe(SUBJECT);
  for await (const msg of sub) {
    const input = msg.data.toString();
    console.log(`📨 ${VERTICAL} received:`, input);

    const response = {
      ok: true,
      vertical: VERTICAL,
      input,
      ts: Date.now(),
      agent: `${VERTICAL}-agent`,
      id: uuid(),
      note: `Stub response from ${VERTICAL} agent`
    };

    msg.respond(Buffer.from(JSON.stringify(response)));
  }
})();
