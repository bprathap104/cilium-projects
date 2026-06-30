#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"

if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
kubectl config use-context "kind-${CLUSTER_NAME}"

# Ensure workloads exist for CT entries
"${ROOT_DIR}/labs/01-architecture/scripts/setup.sh" 2>/dev/null || true

FRONTEND="$(kubectl -n arch-demo get pod -l app=frontend -o jsonpath='{.items[0].metadata.name}' 2>/dev/null || echo '')"
if [[ -n "${FRONTEND}" ]]; then
  kubectl -n arch-demo exec "${FRONTEND}" -- wget -qO- --timeout=3 http://backend.arch-demo.svc >/dev/null 2>&1 || true
fi

echo "eBPF lab environment ready."
