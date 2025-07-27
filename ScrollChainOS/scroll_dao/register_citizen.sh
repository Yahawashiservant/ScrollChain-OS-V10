#!/bin/bash
echo "🆔 Registering ScrollDAO Citizen: $1"
echo "Domain: $2" >> scroll_dao/$1.citizen
echo "Purpose: $3" >> scroll_dao/$1.citizen
echo "Timestamp: $(date)" >> scroll_dao/$1.citizen
echo "✅ Citizenship scroll created for $1"
