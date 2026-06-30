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

kubectl delete -f "${LAB_DIR}/manifests/gateway-api.yaml" --ignore-not-found
kubectl delete -f "${LAB_DIR}/manifests/ingress.yaml" --ignore-not-found
kubectl delete -f "${LAB_DIR}/manifests/demo-app.yaml" --ignore-not-found
kubectl delete namespace mesh-demo --ignore-not-found --wait=false

echo "Lab 03 teardown complete."
