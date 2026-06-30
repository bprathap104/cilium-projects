# Lab 03 — Personal Notes

## Sidecar vs sidecarless

| Aspect | Sidecar mesh | Cilium sidecarless |
|--------|--------------|-------------------|
| Proxy location | Per pod | Per node (Envoy DS) |
| L3/L4 | Via proxy | Kernel BPF |
| Resource overhead | Higher | Lower |
| L7 features | Full proxy | Envoy on node |

## Gateway API vs Ingress

- Ingress: one object, vendor annotations
- Gateway API: separates infra (Gateway) from routing (HTTPRoute)
- `GatewayClass` defines controller (`cilium`)

## Exam flashcards

1. When is WireGuard encryption applied?
2. What is mutual authentication in Cilium service mesh?
