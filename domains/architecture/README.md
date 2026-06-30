# Architecture (20%)

## Exam Competencies

- Understand the role of Cilium in Kubernetes environments
- Cilium architecture
- IP Address Management (IPAM) with Cilium
- Cilium component roles
- Datapath models

## Labs

- **[Lab 01 — Trace a Packet Through Cilium](../labs/01-architecture/)**

## Study Resources

- [Component Overview](https://docs.cilium.io/en/stable/overview/component-overview/)
- [IPAM](https://docs.cilium.io/en/stable/network/concepts/ipam/)
- [eBPF Datapath](https://docs.cilium.io/en/stable/network/ebpf/)
- [CCA Study Guide — Architecture](https://github.com/isovalent/CCA-Study-Guide#architecture---20)

## Exam Drill

1. What are the main functions of the cilium-agent vs cilium-operator?
2. How does Cilium replace kube-proxy when `kubeProxyReplacement=true`?
3. What is a security identity and how is it assigned?
4. Compare `cluster-pool` vs `kubernetes` IPAM modes.
5. What is stored in the BPF ipcache map?
6. When does traffic go through cilium-envoy vs kernel BPF only?
7. What is the difference between overlay and native routing datapaths?
8. Name the Hubble components and their roles.
