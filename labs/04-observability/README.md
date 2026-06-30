# Lab 04 — Network Observability (10%)

**Project:** Hubble Flow Forensics

## Learning Objectives

- Enable and use Hubble for flow observability
- Enable L7 protocol visibility on workloads
- Query flows via CLI and UI with equivalent filters
- Correlate policy verdicts with dropped traffic

## Exam Competencies

- Observability capabilities of Hubble
- Enabling Layer 7 protocol visibility
- Using Hubble from CLI or UI

## Prerequisites

Labs 00–02 complete (policy-demo provides drop scenarios).

## Steps

### 1. Ensure Hubble is enabled

```bash
cilium hubble enable
hubble status
```

### 2. Deploy observability demo

```bash
./labs/04-observability/scripts/setup.sh
```

### 3. Generate traffic

```bash
./labs/04-observability/scripts/generate-traffic.sh
```

### 4. CLI flow forensics

```bash
# All flows in namespace
hubble observe --namespace observability-demo --follow

# HTTP L7 flows
hubble observe --namespace observability-demo --protocol http

# Dropped flows (from Lab 02 policy or local deny policy)
hubble observe --namespace observability-demo --verdict DROPPED

# Pod-to-pod
hubble observe --namespace observability-demo \
  --from-pod observability-demo/client \
  --to-label app=server
```

### 5. Hubble UI

```bash
cilium hubble port-forward &
# Open http://localhost:12000
```

Navigate service map; filter by namespace and verdict.

### 6. L7 visibility

Pods annotated with `policy.cilium.io/proxy-visibility` in manifests. Observe HTTP method/path in flow records.

## Verification

```bash
./labs/04-observability/scripts/verify.sh
```

## Exam Angles

- Hubble Relay vs UI vs CLI architecture
- L3/L4/L7 metadata available in flows
- Verdict types: `FORWARDED`, `DROPPED`, `AUDIT`
- DNS visibility in Hubble metrics

## References

- [Hubble Setup](https://docs.cilium.io/en/latest/gettingstarted/hubble_setup/)
- [Layer 7 Visibility](https://docs.cilium.io/en/stable/observability/visibility/)

## Domain

[domains/network-observability/](../../domains/network-observability/)
