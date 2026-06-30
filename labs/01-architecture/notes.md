# Lab 01 — Personal Notes

## Component map (draw your own diagram)

```
Pod → veth → cilium_host → BPF datapath → (overlay/native) → remote node
                ↓
         cilium-envoy (L7 only)
```

## IPAM comparison

| Mode | Use case |
|------|----------|
| cluster-pool | Default; operator assigns per-node pod CIDRs |
| kubernetes | Host-scope; kubelet assigns from node podCIDR |
| eni/aws | Cloud ENI per pod (AWS) |

## Exam flashcards

1. What is a security identity and how is it derived?
2. What does the IPCache map contain?
