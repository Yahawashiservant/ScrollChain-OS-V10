#!/bin/bash
MSG="${1:-"Query research agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.research.query -d "$MSG"
