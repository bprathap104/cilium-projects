# Lab 05 — eBPF (10%)

**Project:** eBPF vs iptables — See the Difference

## Learning Objectives

- Understand eBPF's role in Cilium's datapath
- Inspect live BPF programs and maps
- Articulate benefits of eBPF vs iptables platforms
- Identify what still requires userspace (L7/Envoy)

## Exam Competencies

- Role of eBPF in Cilium
- eBPF key benefits
- eBPF-based vs iptables-based platforms

## Prerequisites

Lab 00–01 complete with workloads deployed.

## Steps

### 1. Deploy sample workload (if not running)

```bash
./labs/01-architecture/scripts/setup.sh
```

### 2. List BPF programs

```bash
cilium bpf prog list
kubectl -n kube-system exec ds/cilium -- bpftool prog show | head -30
```

### 3. Inspect connection tracking

```bash
cilium bpf ct list global | head -20
```

Generate traffic between arch-demo pods, then re-inspect CT entries.

### 4. Inspect LB and policy maps

```bash
cilium bpf lb list
cilium bpf metrics list
cilium policy get
```

### 5. eBPF vs iptables comparison

Fill in `notes.md` comparison table after inspection.

| Dimension | iptables/ipvs | Cilium eBPF |
|-----------|---------------|-------------|
| Rule update cost | O(n) chain walk | O(1) map lookup |
| Scalability at high churn | Degrades | Stable |
| L7 in kernel | Limited | Via tail calls + Envoy |
| Safety | No verifier | BPF verifier |

### 6. Host routing mode (read-only)

```bash
cilium config view | grep -i bpf-host
```

See [eBPF host routing docs](https://docs.cilium.io/en/stable/operations/performance/tuning/#ebpf-host-routing).

## Verification

```bash
./labs/05-ebpf/scripts/verify.sh
```

## Exam Angles

- Why kernel community moved from iptables to BPF
- BPF verifier guarantees (bounded loops, safe memory)
- What Cilium still runs in userspace

## References

- [Why replace iptables with BPF](https://cilium.io/blog/2018/04/17/why-is-the-kernel-community-replacing-iptables/)
- [Cilium eBPF Datapath](https://docs.cilium.io/en/stable/network/ebpf/)
- [Getting started with eBPF Lab](https://isovalent.com/labs/getting-started-with-ebpf/)

## Domain

[domains/ebpf/](../../domains/ebpf/)
