#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
KIND_DIR="${ROOT_DIR}/kind"

if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
CLUSTER1_NAME="${CLUSTER1_NAME:-cilium-cca-1}"
CLUSTER2_NAME="${CLUSTER2_NAME:-cilium-cca-2}"

usage() {
  cat <<EOF
Usage: $(basename "$0") <command>

Commands:
  create              Create single-cluster KIND profile (cilium-cca)
  delete              Delete single-cluster KIND profile
  create-multicluster Create both Cluster Mesh clusters
  delete-multicluster Delete both Cluster Mesh clusters
  status              Show existing KIND clusters

EOF
}

create_single() {
  if kind get clusters 2>/dev/null | grep -qx "${CLUSTER_NAME}"; then
    echo "Cluster '${CLUSTER_NAME}' already exists."
  else
    kind create cluster --config "${KIND_DIR}/kind-single.yaml"
  fi
  kubectl config use-context "kind-${CLUSTER_NAME}"
  echo "Context set to kind-${CLUSTER_NAME}"
}

delete_single() {
  if kind get clusters 2>/dev/null | grep -qx "${CLUSTER_NAME}"; then
    kind delete cluster --name "${CLUSTER_NAME}"
  else
    echo "Cluster '${CLUSTER_NAME}' does not exist."
  fi
}

create_multicluster() {
  for cfg in kind-clustermesh-1.yaml kind-clustermesh-2.yaml; do
    name="$(grep '^name:' "${KIND_DIR}/${cfg}" | awk '{print $2}')"
    if kind get clusters 2>/dev/null | grep -qx "${name}"; then
      echo "Cluster '${name}' already exists."
    else
      kind create cluster --config "${KIND_DIR}/${cfg}"
    fi
  done
  echo "Multi-cluster profiles ready: ${CLUSTER1_NAME}, ${CLUSTER2_NAME}"
}

delete_multicluster() {
  for name in "${CLUSTER1_NAME}" "${CLUSTER2_NAME}"; do
    if kind get clusters 2>/dev/null | grep -qx "${name}"; then
      kind delete cluster --name "${name}"
    else
      echo "Cluster '${name}' does not exist."
    fi
  done
}

show_status() {
  kind get clusters 2>/dev/null || echo "No KIND clusters found."
}

cmd="${1:-}"
case "${cmd}" in
  create) create_single ;;
  delete) delete_single ;;
  create-multicluster) create_multicluster ;;
  delete-multicluster) delete_multicluster ;;
  status) show_status ;;
  -h|--help|"") usage ;;
  *) echo "Unknown command: ${cmd}" >&2; usage >&2; exit 1 ;;
esac
