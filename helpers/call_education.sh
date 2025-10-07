#!/bin/bash
MSG="${1:-"Query education agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.education.query -d "$MSG"
