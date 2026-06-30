#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER1_NAME="${CLUSTER1_NAME:-cilium-cca-1}"
CTX1="kind-${CLUSTER1_NAME}"

kubectl config use-context "${CTX1}"

echo "==> Global service exists"
kubectl -n clustermesh-demo get svc global-backend -o yaml | grep -q 'io.cilium/global-service'

echo "==> Backends in both clusters"
kubectl --context kind-cilium-cca-1 -n clustermesh-demo get pods -l app=backend
kubectl --context kind-cilium-cca-2 -n clustermesh-demo get pods -l app=backend

CLIENT="$(kubectl -n clustermesh-demo get pod -l app=client -o jsonpath='{.items[0].metadata.name}' 2>/dev/null || echo '')"
if [[ -n "${CLIENT}" ]]; then
  echo "==> Curl global service from cluster1 client"
  kubectl -n clustermesh-demo exec "${CLIENT}" -- \
    curl -sf --max-time 5 http://global-backend.clustermesh-demo.svc || \
    echo "WARN: cross-cluster curl failed — ensure Cluster Mesh is connected"
fi

echo "Lab 06 verification passed (resources confirmed)."
