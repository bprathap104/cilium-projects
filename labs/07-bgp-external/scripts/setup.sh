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

# Upgrade with BGP values if needed
if ! cilium config view 2>/dev/null | grep -qi bgp; then
  cilium upgrade \
    --version "${CILIUM_VERSION:-1.16.5}" \
    --values "${ROOT_DIR}/kind/values/base.yaml" \
    --values "${ROOT_DIR}/kind/values/bgp.yaml" || true
fi

kubectl apply -f "${LAB_DIR}/manifests/bgp-peer.yaml"
kubectl apply -f "${LAB_DIR}/manifests/bgp-peering-policy.yaml"
kubectl apply -f "${LAB_DIR}/manifests/egress-policy.yaml"
kubectl apply -f "${LAB_DIR}/manifests/l2-announcement.yaml"
kubectl apply -f "${LAB_DIR}/manifests/loadbalancer-service.yaml"

# Label first worker for egress gateway demo
WORKER="$(kubectl get nodes -o name | grep worker | head -1 | cut -d/ -f2 || kubectl get nodes -o jsonpath='{.items[0].metadata.name}')"
kubectl label node "${WORKER}" egress-gateway=true --overwrite 2>/dev/null || true

echo "BGP/egress/L2 demo resources applied."
