# Lab 05 — eBPF vs iptables

## Key benefits of eBPF

1. **Programmability** — attach logic at hooks without kernel modules
2. **Performance** — O(1) map lookups vs iptables chain traversal
3. **Safety** — verifier rejects unsafe programs before load
4. **Atomic updates** — replace maps without connection disruption

## Still in userspace

- L7 HTTP/gRPC parsing (cilium-envoy)
- Complex policy compilation (agent)
- Hubble aggregation (relay)

## Exam flashcards

1. Name three reasons iptables scales poorly in K8s
2. What does the BPF verifier enforce?
