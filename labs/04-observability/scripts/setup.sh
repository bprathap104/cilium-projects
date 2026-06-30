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

cilium hubble enable 2>/dev/null || true

kubectl apply -f "${LAB_DIR}/manifests/demo-app.yaml"
kubectl -n observability-demo rollout status deployment/client --timeout=120s
kubectl -n observability-demo rollout status deployment/server --timeout=120s

echo "observability-demo ready."
