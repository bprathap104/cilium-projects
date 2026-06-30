# Network Policy (18%)

## Exam Competencies

- Interpret Cilium Network Policies and intent
- Understand Cilium's identity-based network security model
- Policy enforcement modes
- Policy rule structure
- Kubernetes Network Policies versus Cilium Network Policies

## Labs

- **[Lab 02 — Zero-Trust Microservices](../labs/02-network-policy/)**

## Study Resources

- [Network Policy](https://docs.cilium.io/en/latest/security/policy/)
- [Identity Based Security](https://docs.cilium.io/en/stable/security/network/identity/)
- [Policy Enforcement Mode](https://docs.cilium.io/en/latest/security/policy/intro/)
- [CCA Study Guide — Network Policy](https://github.com/isovalent/CCA-Study-Guide#network-policy---18)

## Exam Drill

1. What triggers creation of a new security identity?
2. Explain `default`, `always`, and `never` policy enforcement modes.
3. What can CNP do that standard Kubernetes NetworkPolicy cannot?
4. What are Cilium entities (`world`, `host`, `remote-node`)?
5. How do `toFQDNs` rules interact with the DNS proxy?
6. What is the difference between `endpointSelector` and `fromEndpoints`?
7. When would you use `CiliumClusterwideNetworkPolicy`?
8. How are L7 HTTP rules enforced — kernel or Envoy?
9. What happens when you change a pod's labels while policies are applied?
10. What is default deny and how do you implement it with CNP?
