#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
kubectl config use-context "kind-${CLUSTER_NAME}"

echo "==> Endpoints exist for arch-demo pods"
cilium endpoint list | grep -q arch-demo

echo "==> Identities allocated"
cilium identity list | grep -q arch-demo

echo "==> Services programmed in BPF LB"
cilium service list | grep -q arch-demo

echo "==> Pod-to-service connectivity"
FRONTEND_POD="$(kubectl -n arch-demo get pod -l app=frontend -o jsonpath='{.items[0].metadata.name}')"
kubectl -n arch-demo exec "${FRONTEND_POD}" -- wget -qO- --timeout=3 http://backend.arch-demo.svc 2>/dev/null | head -1

echo "Lab 01 verification passed."
