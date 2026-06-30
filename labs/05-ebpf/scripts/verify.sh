#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
kubectl config use-context "kind-${CLUSTER_NAME}"

echo "==> BPF programs loaded"
cilium bpf prog list | head -5

echo "==> BPF LB map populated"
cilium bpf lb list | head -5

echo "==> BPF metrics available"
cilium bpf metrics list | head -3

echo "==> bpftool in agent pod"
kubectl -n kube-system exec ds/cilium -- bpftool prog show 2>/dev/null | head -3

echo "Lab 05 verification passed."
