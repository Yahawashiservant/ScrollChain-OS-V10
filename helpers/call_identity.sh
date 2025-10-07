#!/bin/bash
MSG="${1:-"Query identity agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.identity.query -d "$MSG"
