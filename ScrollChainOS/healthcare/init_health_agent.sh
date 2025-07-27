#!/bin/bash
echo "⚕️ Healthcare Agent Triggered"
echo "PatientID: $1 | ConsentCID: $2 | Trait: $3" >> healthcare/health_log.log
