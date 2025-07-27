#!/bin/bash
echo "✅ Consent Ritual Logged"
echo "Entity: $1 | Purpose: $2 | Duration: $3 days" >> consent_protocol/consent.log
echo "Consent Timestamp: $(date)"
