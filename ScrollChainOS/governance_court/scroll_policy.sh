#!/bin/bash
echo "📜 ScrollChain Governance Initiated"
echo "Policy ID: policy_$RANDOM" >> governance_court/policy.log
echo "Originator: $1" >> governance_court/policy.log
echo "Proposal: $2" >> governance_court/policy.log
echo "Timestamp: $(date)" >> governance_court/policy.log
echo "🧾 ScrollPolicy proposed by $1: $2"
