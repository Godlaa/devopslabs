#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

if [[ ! -s nginx/certs/server.crt || ! -s nginx/certs/server.key ]]; then
    ./renew-cert.sh --no-reload
fi

docker build -t nginx-server nginx
docker run -d --name nginx-cont --restart unless-stopped \
    -p 54321:80 -p 54322:443 \
    -v "$PWD/nginx/certs:/etc/nginx/certs:ro" nginx-server
