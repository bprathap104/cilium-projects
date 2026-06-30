# Lab 01 — Architecture (20%)

**Project:** Trace a Packet Through Cilium

## Learning Objectives

- Map Cilium's role as CNI, kube-proxy replacement, and policy enforcer
- Identify component roles and their deployment model
- Compare IPAM modes and observe endpoint allocation
- Inspect datapath: services, LB maps, IP cache, identities

## Exam Competencies

- Understand the role of Cilium in Kubernetes environments
- Cilium architecture and component roles
- IP Address Management (IPAM) with Cilium
- Datapath models

## Prerequisites

Lab 00 complete.

## Steps

### 1. Deploy demo application

```bash
./labs/01-architecture/scripts/setup.sh
kubectl -n arch-demo get pods -o wide
```

### 2. Map Cilium components

```bash
kubectl -n kube-system get ds,deploy | grep -E 'cilium|hubble|envoy'
cilium status
```

| Component | Type | Role |
|-----------|------|------|
| cilium | DaemonSet | Per-node agent: BPF datapath, endpoint management |
| cilium-operator | Deployment | IPAM, identity allocation, CRD reconciliation |
| cilium-envoy | DaemonSet | L7 proxy for HTTP/gRPC policy and visibility |
| hubble-relay | Deployment | Aggregates flows from agents |
| hubble-ui | Deployment | Web UI for flow visualization |

### 3. Trace endpoints and identities

```bash
cilium endpoint list
cilium identity list
cilium endpoint get <frontend-id>
```

Change a pod label and watch identity change:

```bash
kubectl -n arch-demo label pod -l app=frontend tier=web --overwrite
cilium identity list | grep frontend
```

### 4. Inspect service datapath

```bash
kubectl -n arch-demo get svc
cilium service list
cilium bpf lb list
```

### 5. Inspect IP cache (routing)

```bash
cilium bpf ipcache list | head -20
kubectl -n kube-system exec ds/cilium -- cilium-dbg bpf ipcache list | head -20
```

### 6. IPAM deep dive

Current mode is `cluster-pool` (see `kind/values/base.yaml`). Inspect allocation:

```bash
cilium status | grep -i ipam
kubectl -n kube-system get ciliumnodes -o yaml | grep -A5 podCIDRs
```

**Optional comparison:** Reinstall with `ipam.mode=kubernetes` and note differences in endpoint CIDR assignment.

### 7. Datapath model

KIND uses overlay routing by default. Verify:

```bash
cilium status | grep -i routing
cilium config view | grep -i tunnel
```

## Verification

```bash
./labs/01-architecture/scripts/verify.sh
```

## Exam Angles

- Endpoint vs identity vs IP cache — what each stores
- When to use `cluster-pool` vs `kubernetes` vs `eni` IPAM
- What runs in kernel BPF vs userspace (Envoy for L7)
- How kube-proxy replacement affects `cilium service list`

## References

- [Component Overview](https://docs.cilium.io/en/stable/overview/component-overview/)
- [IPAM](https://docs.cilium.io/en/stable/network/concepts/ipam/)
- [eBPF Datapath](https://docs.cilium.io/en/stable/network/ebpf/)

## Domain

[domains/architecture/](../../domains/architecture/)
