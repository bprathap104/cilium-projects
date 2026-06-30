# Cilium & Hubble CLI Cheatsheet

Commands used across CCA labs. Full reference: [Cilium cheatsheet](https://docs.cilium.io/en/stable/cheatsheet/).

## Installation & Status

```bash
cilium install --version <version> --set kubeProxyReplacement=true
cilium status --wait
cilium version
cilium connectivity test
cilium connectivity test --test pod-to-pod
```

## Configuration

```bash
cilium config view
cilium config set policy-enforcement default   # default | always | never
helm get values cilium -n kube-system
```

## Architecture & Endpoints

```bash
cilium endpoint list
cilium endpoint get <id>
cilium identity list
cilium service list
cilium bpf lb list
cilium bpf ipcache list
kubectl -n kube-system exec ds/cilium -- cilium-dbg status
```

## Network Policy

```bash
cilium policy get
cilium policy selectors
kubectl get cnp,ccnp -A
```

## BPF / eBPF

```bash
cilium bpf prog list
cilium bpf ct list global
cilium bpf metrics list
kubectl -n kube-system exec ds/cilium -- bpftool prog show
```

## Hubble

```bash
cilium hubble enable
cilium hubble port-forward &
hubble status
hubble observe
hubble observe --namespace demo --protocol http
hubble observe --verdict DROPPED
hubble observe --from-pod demo/frontend --to-pod demo/backend
```

## Service Mesh

```bash
kubectl get gatewayclass,gateway,httproute -A
kubectl get ingress -A
```

## Cluster Mesh

```bash
cilium clustermesh enable
cilium clustermesh connect --destination-context kind-cilium-cca-2
cilium clustermesh status
```

## BGP

```bash
kubectl get ciliumbgppeeringpolicies,ciliumbgpadvertisements -A
cilium bgp peers
```

## Egress Gateway

```bash
kubectl get ciliumegressgatewaypolicies,ciliumegressgateways -A
```
