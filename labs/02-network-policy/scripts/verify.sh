#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
kubectl config use-context "kind-${CLUSTER_NAME}"

FRONTEND="$(kubectl -n policy-demo get pod -l app=frontend -o jsonpath='{.items[0].metadata.name}')"

echo "==> frontend → backend should succeed"
kubectl -n policy-demo exec "${FRONTEND}" -- curl -sf --max-time 5 http://backend.policy-demo.svc

echo "==> frontend → database should fail (no policy)"
if kubectl -n policy-demo exec "${FRONTEND}" -- curl -sf --max-time 5 http://database.policy-demo.svc 2>/dev/null; then
  echo "ERROR: database access should be denied" >&2
  exit 1
else
  echo "database correctly denied"
fi

echo "==> policies present"
kubectl -n policy-demo get cnp

echo "Lab 02 verification passed."
