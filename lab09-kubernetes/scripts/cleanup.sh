#!/usr/bin/env bash
cd "$(dirname "$0")/.." || exit 1
kubectl delete -k k8s --ignore-not-found
