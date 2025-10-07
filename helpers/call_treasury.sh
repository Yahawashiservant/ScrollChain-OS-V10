#!/bin/bash
MSG="${1:-"Query treasury agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.treasury.query -d "$MSG"
