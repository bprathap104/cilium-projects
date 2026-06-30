# BGP and External Networking (6%)

## Exam Competencies

- Egress connectivity requirements
- Understand options to connect Cilium-managed clusters with external networks

## Labs

- **[Lab 07 — Connect K8s to the Outside World](../labs/07-bgp-external/)**

## Study Resources

- [BGP Control Plane](https://docs.cilium.io/en/stable/network/bgp-control-plane/)
- [Egress Gateway](https://docs.cilium.io/en/stable/network/egress-gateway/)
- [L2 Announcements](https://docs.cilium.io/en/stable/network/l2-announcements/)
- [CCA Study Guide — BGP](https://github.com/isovalent/CCA-Study-Guide#bgp-and-external-networking-6)

## Exam Drill

1. When would you use BGP Control Plane vs L2 Announcements?
2. What can Cilium advertise via BGP (PodCIDR, Service LB IPs)?
3. What problem does Egress Gateway solve?
4. How do you select which node acts as egress gateway?
5. What are typical egress connectivity compliance requirements?
6. What CRD configures BGP peering in Cilium?
