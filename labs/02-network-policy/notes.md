# Lab 02 — Personal Notes

## K8s NP vs CNP

| Feature | K8s NP | CNP |
|---------|--------|-----|
| L7 rules | No | Yes (HTTP, Kafka, gRPC) |
| FQDN egress | No | Yes |
| Entities (world, host) | No | Yes |
| Clusterwide | NetworkPolicy only in ns | CCNP |

## Exam flashcards

1. What triggers a new security identity?
2. What does `policy-enforcement: always` do vs `default`?
