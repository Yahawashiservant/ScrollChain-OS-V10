#!/bin/bash
echo "📜 Sovereignty Receipt Generated"
echo "Entity: $1 | CID: $2 | Transaction: $3" >> sovereignty_receipts/receipt_log.log
echo "Receipt timestamp: $(date)"
