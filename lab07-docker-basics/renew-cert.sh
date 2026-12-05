#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

mkdir -p nginx/certs
openssl req -x509 -nodes -newkey rsa:2048 -days 365 \
    -keyout nginx/certs/server.key -out nginx/certs/server.crt \
    -subj /CN=localhost -addext "subjectAltName=DNS:localhost,IP:127.0.0.1"

if [[ ${1:-} != --no-reload ]]; then
    docker exec nginx-cont nginx -s reload
fi
