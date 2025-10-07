#!/bin/bash
MSG="${1:-"Query compliance agent"}"
curl -s -X POST localhost:3000/api/pub/mesh.vertical.compliance.query -d "$MSG"
