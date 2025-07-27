#!/bin/bash
echo "🧠 Generating Cluster for Domain: $1"
echo "Timestamp: $(date)" >> clusters/$1.cluster
echo "Agents:" >> clusters/$1.cluster
shift
for agent in "$@"; do
  echo "- $agent" >> clusters/$1.cluster
done
echo "✅ Cluster defined: $1"
