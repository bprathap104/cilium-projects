#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
kubectl config use-context "kind-${CLUSTER_NAME}"

echo "==> Checking Cilium CLI"
command -v cilium >/dev/null

echo "==> Checking Cilium status"
cilium status --wait

echo "==> Checking core components"
for label in k8s-app=cilium name=cilium-operator app.kubernetes.io/name=hubble-relay; do
  kubectl -n kube-system get pods -l "${label}" -o wide
done

echo "==> Running quick connectivity test"
cilium connectivity test --test pod-to-pod --timeout 5m

echo "Lab 00 verification passed."
