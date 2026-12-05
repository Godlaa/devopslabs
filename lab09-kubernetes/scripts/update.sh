#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"

tag=${1:-v5}
./build-images.sh "$tag"
kubectl set image deployment/flask-app flask="flask:$tag"
kubectl rollout status deployment/flask-app
