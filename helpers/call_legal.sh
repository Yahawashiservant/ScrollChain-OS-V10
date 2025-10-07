#!/bin/bash
MSG="${1:-"Query legal agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.legal.query -d "$MSG"
