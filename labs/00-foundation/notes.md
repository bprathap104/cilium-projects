# Lab 00 — Personal Notes

## Key takeaways

- Cilium replaces both CNI (pod networking) and kube-proxy (service LB) when `kubeProxyReplacement=true`
- `cilium-operator` manages cluster-wide resources; `cilium` agent runs on every node
- Policy enforcement `default` means no deny until a policy selects endpoints

## Troubleshooting I hit

_(fill in during lab)_

## Exam flashcards

1. What three health checks does `cilium status` summarize?
2. How do you persist config changes vs runtime `cilium config set`?
