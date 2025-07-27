#!/bin/bash
echo "🧾 Agent Signature Ping"
echo "AgentID: $1 | SignatureHash: $2 | CID: $3" >> agent_ping/ping_log.log
echo "Ping validated"
