#!/usr/bin/env bash
set -e
cd "$(dirname "$0")/.."

minikube image load redis:alpine
kubectl apply -k k8s
kubectl rollout status deployment/flask-app
