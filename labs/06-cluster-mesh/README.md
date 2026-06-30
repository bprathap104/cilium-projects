# Lab 06 — Cluster Mesh (10%)

**Project:** Multi-Cluster Service Discovery

## Learning Objectives

- Enable Cluster Mesh between two KIND clusters
- Deploy global services with cross-cluster load balancing
- Verify service discovery and endpoints across clusters
- Apply cluster-wide network policies

## Exam Competencies

- Benefits of Cluster Mesh for multi-cluster connectivity
- Service discovery and load balancing across clusters

## Prerequisites

~12 GB RAM recommended. Multi-cluster KIND profiles:

```bash
./kind/setup.sh create-multicluster
./kind/install-cilium.sh multicluster
```

Or per-cluster with values overlays:

```bash
cilium install --values kind/values/base.yaml --values kind/values/clustermesh-1.yaml  # on cluster1
```

## Steps

### 1. Install Cilium on both clusters

```bash
./labs/06-cluster-mesh/scripts/setup.sh
```

### 2. Enable Cluster Mesh

```bash
./labs/06-cluster-mesh/scripts/enable-clustermesh.sh
cilium clustermesh status --context kind-cilium-cca-1
```

### 3. Deploy global service

```bash
kubectl --context kind-cilium-cca-1 apply -f labs/06-cluster-mesh/manifests/global-service.yaml
kubectl --context kind-cilium-cca-2 apply -f labs/06-cluster-mesh/manifests/global-service.yaml
```

The `io.cilium/global-service: "true"` annotation exposes backends in both clusters.

### 4. Verify cross-cluster LB

```bash
./labs/06-cluster-mesh/scripts/verify.sh
```

From cluster1 client pod, curl the global service and observe responses from both clusters.

### 5. Global policy (optional)

```bash
kubectl apply -f labs/06-cluster-mesh/manifests/global-policy.yaml
```

## Exam Angles

- Unique cluster name and cluster ID requirements
- Global services vs vanilla ClusterIP
- Remote cluster identity in policies
- Failure domains when one cluster disconnects

## References

- [Setting Up Cluster Mesh](https://docs.cilium.io/en/stable/network/clustermesh/clustermesh/)
- [Cluster Mesh Lab](https://isovalent.com/labs/cilium-cluster-mesh/)

## Domain

[domains/cluster-mesh/](../../domains/cluster-mesh/)
