#!/bin/bash
echo "🗳️ Agent $1 votes on Proposal $2"
echo "Vote: $3" >> dao_voting/votes.log
echo "Timestamp: $(date)" >> dao_voting/votes.log
