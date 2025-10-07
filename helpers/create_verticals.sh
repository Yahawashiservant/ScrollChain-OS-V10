#!/bin/bash
set -e

# ==========================================
# ScrollChain Vertical Factory (Batch Mode)
# Usage:
#   ./helpers/create_verticals.sh legal energy compliance ...
# ==========================================

UI_FILE="public/index.html"
mkdir -p agents helpers logs

for V in "$@"; do
  echo "🚀 Creating vertical: $V"

  # 1. Agent
  AGENT_FILE="agents/${V}-agent.js"
  cat > "$AGENT_FILE" <<EOF
const { connect } = require('nats');
const { v4: uuid } = require('uuid');

const VERTICAL = '${V}';
const SUBJECT = \`mesh.vertical.\${VERTICAL}.query\`;

(async () => {
  const nc = await connect({ servers: process.env.NATS_URL });
  console.log(\`🧠 \${VERTICAL.toUpperCase()} agent connected → \${SUBJECT}\`);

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
      note: \`Stub response from \${VERTICAL} agent\`
    };

    msg.respond(Buffer.from(JSON.stringify(response)));
  }
})();
EOF
  echo "✅ Agent created: $AGENT_FILE"

  # 2. Helper
  HELPER_FILE="helpers/call_${V}.sh"
  cat > "$HELPER_FILE" <<EOF
#!/bin/bash
MSG="\${1:-"Query ${V} agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.${V}.query -d "\$MSG"
EOF
  chmod +x "$HELPER_FILE"
  echo "✅ Helper created: $HELPER_FILE"

  # 3. Cockpit UI panel injection (idempotent)
  if ! grep -q "id=\"${V}-input\"" "$UI_FILE"; then
    sed -i "/<\/body>/i \
<div class=\"panel\">\n\
  <h3>${V^} Vertical</h3>\n\
  <input id=\"${V}-input\" placeholder=\"Ask ${V^} agent...\" />\n\
  <button onclick=\"sendToVertical('${V}')\">Send</button>\n\
  <pre id=\"${V}-output\"></pre>\n\
</div>\n" "$UI_FILE"
    echo "✅ Cockpit panel added for $V"
  fi

done

echo "🎉 All requested verticals scaffolded."
echo "👉 Next: restart your orchestrator (./meshctl.sh restart) and run ./list_verticals.sh"
