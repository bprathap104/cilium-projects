# Cluster Mesh (10%)

## Exam Competencies

- Understand the benefits of Cluster Mesh for multi-cluster connectivity
- Achieve service discovery and load balancing across clusters with Cluster Mesh

## Labs

- **[Lab 06 — Multi-Cluster Service Discovery](../labs/06-cluster-mesh/)**

## Study Resources

- [Setting Up Cluster Mesh](https://docs.cilium.io/en/stable/network/clustermesh/clustermesh/)
- [Cluster Mesh Use Cases](https://cilium.io/use-cases/cluster-mesh/)
- [CCA Study Guide — Cluster Mesh](https://github.com/isovalent/CCA-Study-Guide#cluster-mesh---10)

## Exam Drill

1. What are the requirements for `cluster.id` and `cluster.name`?
2. Why must pod CIDRs not overlap between meshed clusters?
3. What annotation enables a global service?
4. How does cross-cluster load balancing work?
5. What connectivity options exist for Cluster Mesh (etcd vs API server)?
6. How do remote cluster identities appear in policies?
7. What happens to global services when one cluster is unreachable?
