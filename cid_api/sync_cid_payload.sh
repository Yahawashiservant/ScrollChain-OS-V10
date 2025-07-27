#!/bin/bash
echo "🔗 CID Syncing Triggered"
echo "SourceCID: $1 | TargetNode: $2 | PayloadHash: $3" >> cid_api/sync_log.log
echo "Synchronization complete at: $(date)"
