#!/usr/bin/env bash
cd "$(dirname "$0")"
docker compose -f docker-compose.local.yaml --env-file .env logs -f --tail=100 l1jserver
