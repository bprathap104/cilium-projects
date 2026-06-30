# CCA Exam Domains — Competency Tracker

Track progress as you complete labs. Mark competencies with `[x]` when confident for the exam.

**Exam:** 90 minutes, multiple-choice | **Pass:** consult [LF handbook](https://docs.linuxfoundation.org/tc-docs/certification/lf-handbook2)

| Domain | Weight | Lab(s) | Status |
|--------|--------|--------|--------|
| [Architecture](#architecture-20) | 20% | [01](../labs/01-architecture/) | [ ] |
| [Network Policy](#network-policy-18) | 18% | [02](../labs/02-network-policy/) | [ ] |
| [Service Mesh](#service-mesh-16) | 16% | [03](../labs/03-service-mesh/) | [ ] |
| [Network Observability](#network-observability-10) | 10% | [04](../labs/04-observability/) | [ ] |
| [Installation & Configuration](#installation-and-configuration-10) | 10% | [00](../labs/00-foundation/) | [ ] |
| [Cluster Mesh](#cluster-mesh-10) | 10% | [06](../labs/06-cluster-mesh/) | [ ] |
| [eBPF](#ebpf-10) | 10% | [05](../labs/05-ebpf/) | [ ] |
| [BGP & External Networking](#bgp-and-external-networking-6) | 6% | [07](../labs/07-bgp-external/) | [ ] |

---

## Architecture (20%)

- [ ] Understand the role of Cilium in Kubernetes environments
- [ ] Cilium architecture
- [ ] IP Address Management (IPAM) with Cilium
- [ ] Cilium component roles
- [ ] Datapath models

**Lab:** [labs/01-architecture](../labs/01-architecture/) | **Domain:** [domains/architecture](../domains/architecture/)

---

## Network Policy (18%)

- [ ] Interpret Cilium Network Policies and intent
- [ ] Understand Cilium's identity-based network security model
- [ ] Policy enforcement modes
- [ ] Policy rule structure
- [ ] Kubernetes Network Policies versus Cilium Network Policies

**Lab:** [labs/02-network-policy](../labs/02-network-policy/) | **Domain:** [domains/network-policy](../domains/network-policy/)

---

## Service Mesh (16%)

- [ ] Know how to use Ingress or Gateway API for ingress routing
- [ ] Service mesh use cases
- [ ] Understand the benefits of Gateway API over Ingress
- [ ] Encrypting traffic in transit with Cilium
- [ ] Sidecar-based versus sidecarless architectures

**Lab:** [labs/03-service-mesh](../labs/03-service-mesh/) | **Domain:** [domains/service-mesh](../domains/service-mesh/)

---

## Network Observability (10%)

- [ ] Understand the observability capabilities of Hubble
- [ ] Enabling Layer 7 protocol visibility
- [ ] Know how to use Hubble from the command line or the Hubble UI

**Lab:** [labs/04-observability](../labs/04-observability/) | **Domain:** [domains/network-observability](../domains/network-observability/)

---

## Installation and Configuration (10%)

- [ ] Know how to use Cilium CLI to query and modify the configuration
- [ ] Using Cilium CLI to install Cilium, run connectivity tests, and monitor its status

**Lab:** [labs/00-foundation](../labs/00-foundation/) | **Domain:** [domains/installation-configuration](../domains/installation-configuration/)

---

## Cluster Mesh (10%)

- [ ] Understand the benefits of Cluster Mesh for multi-cluster connectivity
- [ ] Achieve service discovery and load balancing across clusters with Cluster Mesh

**Lab:** [labs/06-cluster-mesh](../labs/06-cluster-mesh/) | **Domain:** [domains/cluster-mesh](../domains/cluster-mesh/)

---

## eBPF (10%)

- [ ] Understand the role of eBPF in Cilium
- [ ] eBPF key benefits
- [ ] eBPF-based platforms versus iptables-based platforms

**Lab:** [labs/05-ebpf](../labs/05-ebpf/) | **Domain:** [domains/ebpf](../domains/ebpf/)

---

## BGP and External Networking (6%)

- [ ] Egress connectivity requirements
- [ ] Understand options to connect Cilium-managed clusters with external networks

**Lab:** [labs/07-bgp-external](../labs/07-bgp-external/) | **Domain:** [domains/bgp-external-networking](../domains/bgp-external-networking/)

---

## Final Review Checklist

- [ ] Completed all labs 00–07
- [ ] Walked [CCA Study Guide](https://github.com/isovalent/CCA-Study-Guide) doc links
- [ ] Completed [LFS146](https://training.linuxfoundation.org/training/introduction-to-cilium-lfs146/)
- [ ] Reviewed [CLI cheatsheet](cli-cheatsheet.md)
- [ ] Can run `cilium connectivity test` and interpret output from memory
- [ ] Can explain identity vs endpoint vs IP cache without notes
