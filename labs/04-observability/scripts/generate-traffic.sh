#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
kubectl config use-context "kind-${CLUSTER_NAME}"

CLIENT="$(kubectl -n observability-demo get pod -l app=client -o jsonpath='{.items[0].metadata.name}')"

for i in $(seq 1 5); do
  kubectl -n observability-demo exec "${CLIENT}" -- \
    curl -sf --max-time 3 http://server.observability-demo.svc/ >/dev/null || true
done

echo "Traffic generated."
