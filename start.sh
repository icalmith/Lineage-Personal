#!/usr/bin/env bash
# Start the local Lineage server (Docker Desktop required).
set -euo pipefail
cd "$(dirname "$0")"
[ -f .env ] || { cp .env.template .env; echo "Created .env from template - edit passwords if you wish."; }
mkdir -p logs
docker compose -f docker-compose.local.yaml --env-file .env up -d --build
echo "Server starting. Follow logs with: ./logs.sh   Stop with: ./stop.sh"
echo "Game port: 127.0.0.1:2000"
