
#!/bin/bash
set -e

VERTICAL=$1

if [ -z "$VERTICAL" ]; then
  echo "Usage: $0 <vertical-name>"
  exit 1
fi

AGENT_FILE="agents/${VERTICAL}-agent.js"
HELPER_FILE="helpers/call_${VERTICAL}.sh"

echo "🚀 Creating vertical: $VERTICAL"

# Create agent file
cat > "$AGENT_FILE" <<EOF
const { connect } = require('nats');
const { v4: uuid } = require('uuid');

const VERTICAL = '${VERTICAL}';
const SUBJECT = \`mesh.vertical.\${VERTICAL}.query\`;

(async () => {
  const nc = await connect({ servers: process.env.NATS_URL || 'nats://demo.nats.io:4222' });
  console.log(\`🧠 \${VERTICAL.toUpperCase()} agent connected to NATS → \${SUBJECT}\`);

  const sub = nc.subscribe(SUBJECT);
  for await (const msg of sub) {
    const input = msg.data.toString();
    console.log(\`📨 \${VERTICAL} received:\`, input);

    const response = {
      ok: true,
      vertical: VERTICAL,
      input,
      ts: Date.now(),
      agent: \`\${VERTICAL}-agent\`,
      id: uuid(),
      note: \`Response from \${VERTICAL} agent\`
    };

    msg.respond(Buffer.from(JSON.stringify(response)));
  }
})();
EOF

echo "✅ Agent created: $AGENT_FILE"

# Create helper script
cat > "$HELPER_FILE" <<EOF
#!/bin/bash
MSG="\${1:-"Query ${VERTICAL} agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.${VERTICAL}.query -d "\$MSG"
EOF

chmod +x "$HELPER_FILE"
echo "✅ Helper created: $HELPER_FILE"
echo "🎉 Vertical '${VERTICAL}' fully scaffolded!"
