#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER1_NAME="${CLUSTER1_NAME:-cilium-cca-1}"
CLUSTER2_NAME="${CLUSTER2_NAME:-cilium-cca-2}"
CTX1="kind-${CLUSTER1_NAME}"
CTX2="kind-${CLUSTER2_NAME}"

if ! kind get clusters 2>/dev/null | grep -qx "${CLUSTER1_NAME}"; then
  echo "Creating multi-cluster KIND profiles..."
  "${ROOT_DIR}/kind/setup.sh" create-multicluster
fi

kubectl config use-context "${CTX1}"
if ! cilium status --brief 2>/dev/null | grep -q OK; then
  kubectl config use-context "${CTX1}"
  cilium install --version "${CILIUM_VERSION:-1.16.5}" \
    --values "${ROOT_DIR}/kind/values/base.yaml" \
    --values "${ROOT_DIR}/kind/values/clustermesh-1.yaml"
  cilium status --wait
fi

kubectl config use-context "${CTX2}"
if ! cilium status --brief 2>/dev/null | grep -q OK; then
  cilium install --version "${CILIUM_VERSION:-1.16.5}" \
    --values "${ROOT_DIR}/kind/values/base.yaml" \
    --values "${ROOT_DIR}/kind/values/clustermesh-2.yaml"
  cilium status --wait
fi

kubectl --context "${CTX1}" apply -f "${LAB_DIR}/manifests/global-service.yaml"
kubectl --context "${CTX2}" apply -f "${LAB_DIR}/manifests/global-service.yaml"

kubectl --context "${CTX1}" -n clustermesh-demo rollout status deployment/backend --timeout=180s
kubectl --context "${CTX2}" -n clustermesh-demo rollout status deployment/backend --timeout=180s

echo "Cluster Mesh demo workloads deployed on both clusters."
