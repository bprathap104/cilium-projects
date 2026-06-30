#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VALUES_DIR="${ROOT_DIR}/kind/values"

if [[ -f "${ROOT_DIR}/.env" ]]; then
  # shellcheck source=/dev/null
  source "${ROOT_DIR}/.env"
fi

CILIUM_VERSION="${CILIUM_VERSION:-1.16.5}"
CLUSTER_NAME="${KIND_CLUSTER_NAME:-cilium-cca}"
CLUSTER1_NAME="${CLUSTER1_NAME:-cilium-cca-1}"
CLUSTER2_NAME="${CLUSTER2_NAME:-cilium-cca-2}"

usage() {
  cat <<EOF
Usage: $(basename "$0") [options] [profile]

Profiles:
  single        Install on kind-${CLUSTER_NAME} (default)
  cluster1      Install on kind-${CLUSTER1_NAME}
  cluster2      Install on kind-${CLUSTER2_NAME}
  multicluster  Install on both Cluster Mesh clusters

Options:
  --values <file>   Additional Helm values overlay
  --cluster-id <n>  Cluster ID for Cluster Mesh (1 or 2)
  --cluster-name <s> Cluster name label for Cluster Mesh

EOF
}

ensure_cilium_cli() {
  if ! command -v cilium &>/dev/null; then
    echo "cilium CLI not found. Install: https://docs.cilium.io/en/stable/gettingstarted/k8s-install-default/#install-the-cilium-cli" >&2
    exit 1
  fi
}

install_on_context() {
  local context="$1"
  local cluster_id="${2:-}"
  local cm_name="${3:-}"
  local extra_values="${4:-}"

  kubectl config use-context "${context}"

  local -a helm_args=(
    --version "${CILIUM_VERSION}"
    --set kubeProxyReplacement=true
    --set hubble.enabled=true
    --set hubble.relay.enabled=true
    --set hubble.ui.enabled=true
    --set operator.replicas=1
  )

  if [[ -n "${cluster_id}" ]]; then
    helm_args+=(--set cluster.id="${cluster_id}")
    helm_args+=(--set cluster.name="${cm_name}")
  fi

  if [[ -f "${VALUES_DIR}/base.yaml" ]]; then
    helm_args+=(--values "${VALUES_DIR}/base.yaml")
  fi

  if [[ -n "${extra_values}" && -f "${extra_values}" ]]; then
    helm_args+=(--values "${extra_values}")
  fi

  if cilium status --brief 2>/dev/null | grep -q "OK"; then
    echo "Cilium already installed on ${context}. Upgrading..."
    cilium upgrade "${helm_args[@]}"
  else
    cilium install "${helm_args[@]}"
  fi

  cilium status --wait
  echo "Cilium ${CILIUM_VERSION} ready on ${context}"
}

profile="single"
extra_values=""
cluster_id=""
cm_name=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --values) extra_values="$2"; shift 2 ;;
    --cluster-id) cluster_id="$2"; shift 2 ;;
    --cluster-name) cm_name="$2"; shift 2 ;;
    single|cluster1|cluster2|multicluster) profile="$1"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown argument: $1" >&2; usage >&2; exit 1 ;;
  esac
done

ensure_cilium_cli

case "${profile}" in
  single)
    install_on_context "kind-${CLUSTER_NAME}" "" "" "${extra_values}"
    ;;
  cluster1)
    install_on_context "kind-${CLUSTER1_NAME}" "${cluster_id:-1}" "${cm_name:-cluster1}" "${extra_values}"
    ;;
  cluster2)
    install_on_context "kind-${CLUSTER2_NAME}" "${cluster_id:-2}" "${cm_name:-cluster2}" "${extra_values}"
    ;;
  multicluster)
    install_on_context "kind-${CLUSTER1_NAME}" "1" "cluster1" "${extra_values}"
    install_on_context "kind-${CLUSTER2_NAME}" "2" "cluster2" "${extra_values}"
    ;;
esac
