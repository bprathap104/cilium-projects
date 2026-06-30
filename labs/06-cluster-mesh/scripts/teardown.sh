#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
LAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

for ctx in kind-cilium-cca-1 kind-cilium-cca-2; do
  kubectl --context "${ctx}" delete -f "${LAB_DIR}/manifests/global-policy.yaml" --ignore-not-found 2>/dev/null || true
  kubectl --context "${ctx}" delete -f "${LAB_DIR}/manifests/global-service.yaml" --ignore-not-found 2>/dev/null || true
  kubectl --context "${ctx}" delete namespace clustermesh-demo --ignore-not-found --wait=false 2>/dev/null || true
done

echo "Lab 06 teardown complete."
