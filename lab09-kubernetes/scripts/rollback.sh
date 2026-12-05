#!/usr/bin/env bash
set -e

kubectl rollout undo deployment/flask-app
kubectl rollout status deployment/flask-app
