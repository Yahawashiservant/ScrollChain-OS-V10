const { connect } = require('nats');
const { v4: uuid } = require('uuid');

const VERTICAL = 'supplychain';
const SUBJECT = `mesh.vertical.${VERTICAL}.query`;

(async () => {
  const nc = await connect({ servers: process.env.NATS_URL || 'nats://demo.nats.io:4222' });
  console.log(`🧠 ${VERTICAL.toUpperCase()} agent connected to NATS → ${SUBJECT}`);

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
      note: `Response from ${VERTICAL} agent`
    };

    msg.respond(Buffer.from(JSON.stringify(response)));
  }
})();
