#!/bin/bash
MSG="${1:-"Query logistics agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.logistics.query -d "$MSG"
