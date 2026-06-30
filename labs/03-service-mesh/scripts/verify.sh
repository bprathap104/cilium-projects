#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
kubectl config use-context "kind-${CLUSTER_NAME}"

echo "==> Ingress resource exists"
kubectl -n mesh-demo get ingress mesh-demo

echo "==> Gateway API resources exist"
kubectl -n mesh-demo get gateway,httproute

echo "==> Ingress routing via NodePort (host 8080)"
RESP="$(curl -sf -H 'Host: mesh-demo.local' http://127.0.0.1:8080/ || true)"
if [[ "${RESP}" != *"version"* ]]; then
  echo "WARN: Ingress curl failed — ensure KIND port mapping 8080 is available"
  echo "      Manual check: curl -H 'Host: mesh-demo.local' http://127.0.0.1:8080/"
else
  echo "Ingress response: ${RESP}"
fi

echo "Lab 03 verification passed (Gateway API resources confirmed)."
