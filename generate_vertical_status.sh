
#!/bin/bash
set -e

OUTFILE="vertical_status.json"
echo "🧠 Generating $OUTFILE..."

VERTICALS=$(ls agents 2>/dev/null | grep -E '^[a-z]+-agent\.js$' | sed 's/-agent\.js//' | sort || echo "")

echo "[" > $OUTFILE

FIRST=true
for V in $VERTICALS; do
  SUBJECT="mesh.vertical.$V.query"
  STATUS=$(ps aux | grep "[V]ERTICAL=$V node agents/$V-agent.js" || true)
  HEALTH=$( [ -n "$STATUS" ] && echo "true" || echo "false" )
  PID=$(echo "$STATUS" | awk '{print $2}')

  if [ "$FIRST" = false ]; then
    echo "," >> $OUTFILE
  fi
  FIRST=false

  echo "  {" >> $OUTFILE
  echo "    \"vertical\": \"$V\"," >> $OUTFILE
  echo "    \"subject\": \"$SUBJECT\"," >> $OUTFILE
  echo "    \"active\": $HEALTH," >> $OUTFILE
  echo "    \"pid\": \"${PID:-null}\"" >> $OUTFILE
  echo "  }" >> $OUTFILE
done

echo "]" >> $OUTFILE

echo "✅ Status written to $OUTFILE"
