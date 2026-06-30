# Cilium Certified Associate (CCA) — Practical Projects

Hands-on lab curriculum for the [Cilium Certified Associate](https://training.linuxfoundation.org/certification/cilium-certified-associate-cca/) exam. Designed for Kubestronauts pursuing Golden Kubestronaut.

## Prerequisites

| Tool | Purpose |
|------|---------|
| [kind](https://kind.sigs.k8s.io/) | Local Kubernetes clusters |
| [kubectl](https://kubernetes.io/docs/tasks/tools/) | Cluster management |
| [helm](https://helm.sh/) | Cilium Helm chart |
| [cilium CLI](https://docs.cilium.io/en/stable/gettingstarted/k8s-install-default/#install-the-cilium-cli) | Install, configure, debug |
| [hubble CLI](https://docs.cilium.io/en/stable/observability/hubble/setup/) | Flow observability |
| Docker | KIND runtime (~8 GB RAM for single cluster, ~12 GB for multi-cluster) |

## Quick Start

```bash
cp .env.example .env
./kind/setup.sh create
./kind/install-cilium.sh
./labs/00-foundation/scripts/verify.sh
```

## Lab Index

| Lab | Domain | Weight | Description |
|-----|--------|--------|-------------|
| [00-foundation](labs/00-foundation/) | Installation & Configuration | 10% | Install Cilium, connectivity tests, health checks |
| [01-architecture](labs/01-architecture/) | Architecture | 20% | Components, IPAM, datapath inspection |
| [02-network-policy](labs/02-network-policy/) | Network Policy | 18% | CNP, identity-based security, L7 policy |
| [03-service-mesh](labs/03-service-mesh/) | Service Mesh | 16% | Ingress, Gateway API, encryption |
| [04-observability](labs/04-observability/) | Network Observability | 10% | Hubble CLI/UI, L7 visibility |
| [05-ebpf](labs/05-ebpf/) | eBPF | 10% | BPF maps, datapath vs iptables |
| [06-cluster-mesh](labs/06-cluster-mesh/) | Cluster Mesh | 10% | Multi-cluster service discovery |
| [07-bgp-external](labs/07-bgp-external/) | BGP & External Networking | 6% | BGP control plane, egress gateway, L2 |

Domain cross-references: [domains/](domains/)

## Study Resources

- [CCA Study Guide (Isovalent)](https://github.com/isovalent/CCA-Study-Guide)
- [LFS146 Introduction to Cilium](https://training.linuxfoundation.org/training/introduction-to-cilium-lfs146/)
- [Isovalent Labs Map](https://labs-map.isovalent.com/)
- [Cilium Documentation](https://docs.cilium.io/en/stable/)
- [Exam competency tracker](docs/exam-domains.md)
- [CLI cheatsheet](docs/cli-cheatsheet.md)

## Cluster Profiles

| Profile | Clusters | Used by |
|---------|----------|---------|
| Single | `cilium-cca` | Labs 00–05 |
| Multi | `cilium-cca-1`, `cilium-cca-2` | Labs 06–07 |

```bash
# Single cluster (default)
./kind/setup.sh create

# Multi-cluster
./kind/setup.sh create-multicluster
```

## Pinned Versions

Cilium and CLI versions are pinned in [`.env.example`](.env.example). Copy to `.env` and adjust if needed.
