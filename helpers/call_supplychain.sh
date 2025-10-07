#!/bin/bash
MSG="${1:-"Query supplychain agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.supplychain.query -d "$MSG"
