#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

docker compose -f flask-redis/compose.yaml up -d --build
docker compose -f monitoring/compose.yaml up -d
