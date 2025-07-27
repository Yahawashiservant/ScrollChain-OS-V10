#!/bin/bash
echo "🗳️ ScrollCitizen Vote Cast"
echo "Citizen: $1 | Proposal: $2 | Vote: $3" >> vote_protocol/vote_log.log
echo "Vote timestamp: $(date)"
