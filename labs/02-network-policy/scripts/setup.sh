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
kubectl -n policy-demo rollout status deployment/frontend --timeout=120s
kubectl -n policy-demo rollout status deployment/backend --timeout=120s
kubectl -n policy-demo rollout status deployment/database --timeout=120s

kubectl apply -f "${LAB_DIR}/manifests/policies/01-default-deny.yaml"
kubectl apply -f "${LAB_DIR}/manifests/policies/02-allow-frontend-to-backend.yaml"

echo "policy-demo ready with default-deny + frontend→backend allow."
