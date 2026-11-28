#!/usr/bin/env bash
# Stop the local server; character data stays in the Docker volume.
cd "$(dirname "$0")"
docker compose -f docker-compose.local.yaml --env-file .env down
