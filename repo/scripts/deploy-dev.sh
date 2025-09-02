#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="dev"
IMAGE_TAG="${1:-$CI_COMMIT_SHORT_SHA}"

# substitui tag no manifest e aplica
sed "s|\${CI_COMMIT_SHORT_SHA}|${IMAGE_TAG}|g" k8s/dev/deployment.yaml | kubectl apply -n ${NAMESPACE} -f -
kubectl apply -n ${NAMESPACE} -f k8s/dev/service.yaml

# opcional: rollout status
kubectl -n ${NAMESPACE} rollout status deployment/quarkus-app --timeout=90s
