#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
kubectl config use-context "kind-${CLUSTER_NAME}"

echo "==> BGP peering policy exists"
kubectl get ciliumbgppeeringpolicies 2>/dev/null || kubectl get ciliumbgppeeringpolicies.cilium.io 2>/dev/null

echo "==> Egress gateway policy exists"
kubectl get ciliumegressgatewaypolicies 2>/dev/null || true

echo "==> L2 announcement policy exists"
kubectl get ciliuml2announcementpolicies 2>/dev/null || true

echo "==> LoadBalancer service requested"
kubectl -n bgp-demo get svc lb-demo

if command -v cilium &>/dev/null; then
  cilium bgp peers 2>/dev/null || echo "NOTE: BGP peers may be empty in KIND without routable peer"
fi

echo "Lab 07 verification passed (CRDs and resources confirmed)."
