#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

docker compose -f monitoring/compose.yaml down
docker compose -f flask-redis/compose.yaml down
