# Lab 00 — Installation and Configuration (10%)

**Project:** Cilium Bootstrap & Health Dashboard

## Learning Objectives

- Install Cilium with the Cilium CLI and pinned Helm values
- Query and modify Cilium configuration at runtime
- Run connectivity tests and interpret results
- Monitor cluster health with `cilium status` and BPF metrics

## Exam Competencies

- Know how to use Cilium CLI to query and modify configuration
- Use Cilium CLI to install Cilium, run connectivity tests, and monitor status

## Prerequisites

```bash
cp .env.example .env
./kind/setup.sh create
./kind/install-cilium.sh
```

## Steps

### 1. Verify installation

```bash
cilium version
cilium status --wait
kubectl -n kube-system get pods -l k8s-app=cilium
```

Note components: `cilium` (DaemonSet), `cilium-operator`, `cilium-envoy`, `hubble-relay`, `hubble-ui`.

### 2. Inspect configuration

```bash
cilium config view
helm get values cilium -n kube-system
```

### 3. Modify runtime configuration

```bash
# View current policy enforcement mode
cilium config view | grep policy-enforcement

# Set policy enforcement (revert after Lab 02 if needed)
cilium config set policy-enforcement default
```

Valid modes: `default` (enforces when policies exist), `always`, `never`.

### 4. Run connectivity tests

```bash
# Full suite (takes several minutes)
cilium connectivity test

# Quick smoke test
cilium connectivity test --test pod-to-pod --test service
```

### 5. Monitor health

```bash
cilium status
cilium bpf metrics list
kubectl -n kube-system logs -l k8s-app=cilium --tail=20
```

### 6. Troubleshooting runbook

| Symptom | Check |
|---------|-------|
| Pods stuck `ContainerCreating` | `kubectl -n kube-system get pods`; CNI not ready |
| `kube-proxy` conflicts | KIND config uses `kubeProxyMode: none` |
| BPF mount issues | `cilium status` → BPF filesystem mount |
| Connectivity test DNS failures | CoreDNS running; Hubble DNS metrics |

## Verification

```bash
./labs/00-foundation/scripts/verify.sh
```

## Exam Angles

- What does `cilium status` report about kube-proxy replacement?
- When is `cilium connectivity test` insufficient for production validation?
- Difference between `cilium install` and `cilium upgrade`
- Which components run per-node vs cluster-wide?

## References

- [Cilium Quick Installation](https://docs.cilium.io/en/latest/gettingstarted/k8s-install-default/)
- [Cilium Command Cheat Sheet](https://docs.cilium.io/en/stable/cheatsheet/)
- [Getting Started with Cilium Lab](https://isovalent.com/labs/getting-started-with-cilium/)

## Domain

[domains/installation-configuration/](../../domains/installation-configuration/)
