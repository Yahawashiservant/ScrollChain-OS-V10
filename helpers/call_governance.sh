#!/bin/bash
MSG="${1:-"Query governance agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.governance.query -d "$MSG"
