# Lab 03 — Service Mesh (16%)

**Project:** Sidecarless Ingress & Encrypted Mesh

## Learning Objectives

- Configure Cilium Ingress Controller
- Deploy Gateway API resources (`GatewayClass`, `Gateway`, `HTTPRoute`)
- Enable transparent encryption (WireGuard)
- Compare sidecar-based vs sidecarless architectures

## Exam Competencies

- Ingress or Gateway API for ingress routing
- Service mesh use cases
- Benefits of Gateway API over Ingress
- Encrypting traffic in transit with Cilium
- Sidecar-based vs sidecarless architectures

## Prerequisites

Labs 00–01 complete. Gateway API CRDs installed by Cilium when `gatewayAPI.enabled=true`.

## Steps

### 1. Deploy mesh demo app

```bash
./labs/03-service-mesh/scripts/setup.sh
```

### 2. Kubernetes Ingress

```bash
kubectl apply -f labs/03-service-mesh/manifests/ingress.yaml
curl -H "Host: mesh-demo.local" http://127.0.0.1:8080/
```

### 3. Gateway API

```bash
kubectl apply -f labs/03-service-mesh/manifests/gateway-api.yaml
curl -H "Host: api.mesh-demo.local" http://127.0.0.1:8080/v1
curl -H "Host: api.mesh-demo.local" http://127.0.0.1:8080/v2
```

Compare resource model:
- **Ingress:** single resource, implementation-specific annotations
- **Gateway API:** `GatewayClass` → `Gateway` (infra) + `HTTPRoute` (app routing)

### 4. Transparent encryption (optional overlay)

```bash
./kind/install-cilium.sh single --values kind/values/encryption-wireguard.yaml
# Generate traffic; observe encrypted flows in Hubble (Lab 04)
```

### 5. Sidecar vs sidecarless

Document in `notes.md`:
- **Sidecar (Istio/Linkerd):** per-pod proxy, L7 in userspace container
- **Sidecarless (Cilium):** L3/L4 in kernel BPF, L7 via `cilium-envoy` on node

## Verification

```bash
./labs/03-service-mesh/scripts/verify.sh
```

## Exam Angles

- Gateway API roles: `GatewayClass`, `Gateway`, `HTTPRoute`, `ReferenceGrant`
- Node-level WireGuard vs pod-level mTLS
- Mutual authentication concepts in Cilium service mesh

## References

- [Gateway API Support](https://docs.cilium.io/en/stable/network/servicemesh/gateway-api/gateway-api/)
- [Cilium Ingress Controller Lab](https://isovalent.com/labs/cilium-ingress-controller/)
- [Transparent Encryption Lab](https://isovalent.com/labs/cilium-transparent-encryption-with-ipsec-and-wireguard/)

## Domain

[domains/service-mesh/](../../domains/service-mesh/)
