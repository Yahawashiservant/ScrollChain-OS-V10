#!/bin/bash
echo "🔐 Vault Access Initiated"
echo "Citizen: $1 accessing Vault: $2" >> citizen_vaults/access.log
echo "Access granted to $1 for $2 at $(date)"
