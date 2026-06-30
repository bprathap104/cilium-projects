#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
kubectl config use-context "kind-${CLUSTER_NAME}"

kubectl apply -f "${LAB_DIR}/manifests/demo-app.yaml"
kubectl -n mesh-demo rollout status deployment/web-v1 --timeout=120s
kubectl -n mesh-demo rollout status deployment/web-v2 --timeout=120s

kubectl apply -f "${LAB_DIR}/manifests/ingress.yaml"
kubectl apply -f "${LAB_DIR}/manifests/gateway-api.yaml"

echo "mesh-demo ready with Ingress and Gateway API."
