# Lab 07 — BGP and External Networking (6%)

**Project:** Connect K8s to the Outside World

## Learning Objectives

- Configure Cilium BGP Control Plane to advertise routes
- Implement Egress Gateway for stable egress IPs
- Understand L2 Announcements as BGP alternative
- Choose the right external connectivity option per use case

## Exam Competencies

- Egress connectivity requirements
- Options to connect Cilium-managed clusters with external networks

## Prerequisites

Single cluster for egress/L2 labs; BGP peer simulator for BGP track.

```bash
./kind/setup.sh create
./kind/install-cilium.sh single --values kind/values/bgp.yaml
./labs/07-bgp-external/scripts/setup.sh
```

## Steps

### Track A — BGP Control Plane

Deploy FRR BGP peer and peering policy:

```bash
kubectl apply -f labs/07-bgp-external/manifests/bgp-peer.yaml
kubectl apply -f labs/07-bgp-external/manifests/bgp-peering-policy.yaml
cilium bgp peers
```

### Track B — Egress Gateway

```bash
kubectl apply -f labs/07-bgp-external/manifests/egress-gateway.yaml
kubectl apply -f labs/07-bgp-external/manifests/egress-policy.yaml
```

Label a node as egress gateway; verify selected pods use stable egress IP.

### Track C — L2 Announcements

```bash
kubectl apply -f labs/07-bgp-external/manifests/l2-announcement.yaml
```

L2 mode announces LoadBalancer IPs on the local L2 segment — useful without BGP.

## When to use what

| Option | Use case |
|--------|----------|
| BGP Control Plane | Integrate with ToR routers, advertise PodCIDR/LB IPs |
| Egress Gateway | Fixed source IP for compliance/allowlisting |
| L2 Announcements | Bare-metal / edge without BGP |

## Verification

```bash
./labs/07-bgp-external/scripts/verify.sh
```

## Exam Angles

- Difference between advertising Service LB IP vs PodCIDR
- Egress gateway node selection via labels
- L2 vs BGP trade-offs

## References

- [BGP Control Plane](https://docs.cilium.io/en/stable/network/bgp-control-plane/)
- [Egress Gateway](https://docs.cilium.io/en/stable/network/egress-gateway/)
- [L2 Announcements](https://docs.cilium.io/en/stable/network/l2-announcements/)
- [BGP on Cilium Lab](https://isovalent.com/labs/bgp-on-cilium/)

## Domain

[domains/bgp-external-networking/](../../domains/bgp-external-networking/)
