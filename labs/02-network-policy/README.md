# Lab 02 — Network Policy (18%)

**Project:** Zero-Trust Microservices

## Learning Objectives

- Implement default-deny with `CiliumNetworkPolicy`
- Compare Kubernetes NetworkPolicy vs CiliumNetworkPolicy capabilities
- Understand identity-based security and label changes
- Apply L7 HTTP policies
- Toggle policy enforcement modes

## Exam Competencies

- Interpret Cilium Network Policies and intent
- Identity-based network security model
- Policy enforcement modes
- Policy rule structure
- Kubernetes Network Policies vs Cilium Network Policies

## Prerequisites

Labs 00–01 complete.

## Steps

### 1. Deploy policy demo app

```bash
./labs/02-network-policy/scripts/setup.sh
```

### 2. Scenario A — Default deny + allow by label

```bash
kubectl apply -f labs/02-network-policy/manifests/policies/01-default-deny.yaml
kubectl apply -f labs/02-network-policy/manifests/policies/02-allow-frontend-to-backend.yaml
./labs/02-network-policy/scripts/verify.sh
```

### 3. Scenario B — K8s NP vs CNP

Compare `manifests/policies/03-k8s-networkpolicy.yaml` vs `04-cnp-fqdn.yaml`:
- K8s NP: L3/L4 only, label selectors
- CNP: `toFQDNs`, `toEntities`, `toCIDR`, L7 rules

### 4. Scenario C — Identity-based security

```bash
cilium identity list | grep policy-demo
kubectl -n policy-demo label pod -l app=backend role=api --overwrite
cilium identity list | grep policy-demo
```

### 5. Scenario D — L7 HTTP policy

```bash
kubectl apply -f labs/02-network-policy/manifests/policies/05-l7-http-policy.yaml
# GET / allowed, POST / denied
```

### 6. Scenario E — Enforcement modes

```bash
cilium config set policy-enforcement always   # audit all traffic
cilium config set policy-enforcement default  # restore
```

## Verification

```bash
./labs/02-network-policy/scripts/verify.sh
```

## Exam Angles

- Entity selectors: `world`, `host`, `remote-node`, `cluster`
- `endpointSelector` vs `fromEndpoints` / `toEndpoints`
- `CiliumClusterwideNetworkPolicy` scope
- DNS-based `toFQDNs` requires DNS proxy

## References

- [Network Policy](https://docs.cilium.io/en/latest/security/policy/)
- [Identity Based Security](https://docs.cilium.io/en/stable/security/network/identity/)

## Domain

[domains/network-policy/](../../domains/network-policy/)
