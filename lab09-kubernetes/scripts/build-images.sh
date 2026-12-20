#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."

tag=${1:-v1}
docker build --build-arg APP_VERSION="$tag" -t "flask:$tag" ../lab08-docker-compose/flask-redis
minikube image load --daemon "flask:$tag"
