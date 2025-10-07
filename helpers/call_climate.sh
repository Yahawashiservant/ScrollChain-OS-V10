#!/bin/bash
MSG="${1:-"Query climate agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.climate.query -d "$MSG"
