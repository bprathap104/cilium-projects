# Network Observability (10%)

## Exam Competencies

- Understand the observability capabilities of Hubble
- Enabling Layer 7 protocol visibility
- Know how to use Hubble from the command line or the Hubble UI

## Labs

- **[Lab 04 — Hubble Flow Forensics](../labs/04-observability/)**

## Study Resources

- [Hubble Setup](https://docs.cilium.io/en/latest/gettingstarted/hubble_setup/)
- [Layer 7 Visibility](https://docs.cilium.io/en/stable/observability/visibility/)
- [CCA Study Guide — Network Observability](https://github.com/isovalent/CCA-Study-Guide#network-observability---10)

## Exam Drill

1. What flow metadata is available at L3, L4, and L7?
2. What are common Hubble verdicts (`FORWARDED`, `DROPPED`, etc.)?
3. How do you enable L7 visibility on a pod?
4. What is the role of Hubble Relay?
5. Write three `hubble observe` filters for dropped HTTP traffic.
6. How does Hubble help debug network policy issues?
7. What DNS observability does Hubble provide?
