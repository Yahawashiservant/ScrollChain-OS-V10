#!/bin/bash
set -e
echo "🧠 Generating vertical_status.json..."

if [ -f orchestrator_status.json ]; then
  cp orchestrator_status.json vertical_status.json
  echo "✅ from orchestrator_status.json"
  exit 0
fi

OUT="["
for FILE in agents/*.js; do
  [ -e "$FILE" ] || continue
  BASE=$(basename "$FILE")
  if [[ "$BASE" == *"-agent.js" ]]; then
    NAME="${BASE%-agent.js}"
  elif [[ "$BASE" == factory-*.js ]]; then
    NAME="${BASE%.js}"
  else
    continue
  fi
  SUBJECT="mesh.agent.${NAME}.query"
  PID=$(pgrep -f "${BASE}" || echo "null")
  ACTIVE=false; [ "$PID" != "null" ] && ACTIVE=true
  OUT="$OUT
  {\"agent\":\"$NAME\",\"file\":\"$BASE\",\"subject\":\"$SUBJECT\",\"active\":$ACTIVE,\"pid\":\"$PID\"},"
done
echo "${OUT%,}
]" > vertical_status.json
echo "✅ wrote vertical_status.json"
