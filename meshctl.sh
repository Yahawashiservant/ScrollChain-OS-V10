
#!/bin/bash
# ScrollChain Mesh Control for Replit
set -e

CMD="${1:-status}"

case "$CMD" in
  start)
    echo "🚀 Starting ScrollChain Mesh..."
    node mesh_orchestrator.js start
    ;;
  stop)
    echo "🛑 Stopping ScrollChain Mesh..."
    node mesh_orchestrator.js stop
    ;;
  status)
    echo "📊 Mesh Status:"
    node mesh_orchestrator.js status
    ;;
  restart)
    echo "🔄 Restarting ScrollChain Mesh..."
    node mesh_orchestrator.js stop
    sleep 2
    node mesh_orchestrator.js start
    ;;
  *)
    echo "Usage: ./meshctl.sh [start|stop|restart|status]"
    exit 1
    ;;
esac
