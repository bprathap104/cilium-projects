#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"

if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER1_NAME="${CLUSTER1_NAME:-cilium-cca-1}"
CLUSTER2_NAME="${CLUSTER2_NAME:-cilium-cca-2}"
CTX1="kind-${CLUSTER1_NAME}"
CTX2="kind-${CLUSTER2_NAME}"

kubectl config use-context "${CTX1}"

echo "==> Enable Cluster Mesh on cluster 1"
cilium clustermesh enable --context "${CTX1}" || true

echo "==> Enable Cluster Mesh on cluster 2"
cilium clustermesh enable --context "${CTX2}" || true

echo "==> Connect clusters"
cilium clustermesh connect \
  --context "${CTX1}" \
  --destination-context "${CTX2}" || true

echo "==> Cluster Mesh status"
cilium clustermesh status --context "${CTX1}" || cilium status --context "${CTX1}"

echo "Cluster Mesh enablement complete. If connect failed, see README troubleshooting."
