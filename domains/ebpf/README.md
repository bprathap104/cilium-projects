# eBPF (10%)

## Exam Competencies

- Understand the role of eBPF in Cilium
- eBPF key benefits
- eBPF-based platforms versus iptables-based platforms

## Labs

- **[Lab 05 — eBPF vs iptables](../labs/05-ebpf/)**

## Study Resources

- [Why replace iptables with BPF](https://cilium.io/blog/2018/04/17/why-is-the-kernel-community-replacing-iptables/)
- [Cilium eBPF Datapath](https://docs.cilium.io/en/stable/network/ebpf/)
- [CCA Study Guide — eBPF](https://github.com/isovalent/CCA-Study-Guide#ebpf---10)

## Exam Drill

1. What is eBPF and where does it run?
2. What does the BPF verifier guarantee?
3. Why does iptables scale poorly in large Kubernetes clusters?
4. Name three benefits of eBPF for networking.
5. What Cilium functions still run in userspace?
6. What BPF maps does Cilium use for load balancing?
7. How does eBPF enable identity-based policy without per-IP rules?
