#!/bin/bash
MSG="${1:-"Query energy agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.energy.query -d "$MSG"
