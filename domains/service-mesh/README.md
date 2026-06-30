# Service Mesh (16%)

## Exam Competencies

- Know how to use Ingress or Gateway API for ingress routing
- Service mesh use cases
- Understand the benefits of Gateway API over Ingress
- Encrypting traffic in transit with Cilium
- Sidecar-based versus sidecarless architectures

## Labs

- **[Lab 03 — Sidecarless Ingress & Encrypted Mesh](../labs/03-service-mesh/)**

## Study Resources

- [Gateway API Support](https://docs.cilium.io/en/stable/network/servicemesh/gateway-api/gateway-api/)
- [Cilium Service Mesh](https://isovalent.com/blog/post/cilium-service-mesh/)
- [Mutual Authentication](https://docs.cilium.io/en/stable/network/servicemesh/mutual-authentication/mutual-authentication/)
- [CCA Study Guide — Service Mesh](https://github.com/isovalent/CCA-Study-Guide#service-mesh---16)

## Exam Drill

1. Name three service mesh use cases (resiliency, security, traffic management).
2. What resources make up the Gateway API model?
3. Why is Gateway API considered more extensible than Ingress?
4. How does Cilium implement sidecarless L7 policy?
5. What is transparent encryption and when is WireGuard used?
6. Compare node-level encryption vs pod-level mTLS.
7. What is mutual authentication in Cilium service mesh?
8. What `ingressClassName` / `gatewayClassName` does Cilium provide?
