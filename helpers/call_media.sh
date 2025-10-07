#!/bin/bash
MSG="${1:-"Query media agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.media.query -d "$MSG"
