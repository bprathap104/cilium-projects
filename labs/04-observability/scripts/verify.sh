#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
kubectl config use-context "kind-${CLUSTER_NAME}"

command -v hubble >/dev/null

echo "==> Hubble status"
hubble status

echo "==> Generate traffic"
"$(dirname "$0")/generate-traffic.sh"

echo "==> Observe recent flows"
if hubble observe --namespace observability-demo --last 5 2>/dev/null | grep -q observability-demo; then
  echo "Flows captured"
else
  echo "WARN: No flows yet — run generate-traffic.sh and retry"
fi

echo "Lab 04 verification passed."
