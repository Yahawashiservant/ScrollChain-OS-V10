#!/bin/bash

echo "🜏 Initiating glyphcleave..."

# Locate active glyph daemon (excluding grep itself)
PID=$(ps aux | grep glyph_lineage_daemon.sh | grep -v grep | awk '{print $2}')

if [ -z "$PID" ]; then
  echo "🜓 No glyph lineage daemon found."
else
  echo "🜃 Killing glyph lineage daemon with PID $PID..."
  kill -9 "$PID"
  echo "🗡️ Daemon terminated."
fi

# Remove logs
echo "🜄 Purging nohup.out and vault logs..."
rm -f nohup.out vault_logs/*.log
echo "🧽 Logs cleared."

# Optional: Reset visual propagation (add command here if needed)

echo "✅ glyphcleave complete."
