# Installation and Configuration (10%)

## Exam Competencies

- Know how to use Cilium CLI to query and modify the configuration
- Using Cilium CLI to install Cilium, run connectivity tests, and monitor its status

## Labs

- **[Lab 00 — Cilium Bootstrap & Health Dashboard](../labs/00-foundation/)**

## Study Resources

- [Cilium Quick Installation](https://docs.cilium.io/en/latest/gettingstarted/k8s-install-default/)
- [Cilium Command Cheat Sheet](https://docs.cilium.io/en/stable/cheatsheet/)
- [CCA Study Guide — Installation](https://github.com/isovalent/CCA-Study-Guide#installation-and-configuration---10)

## Exam Drill

1. What does `cilium install` vs `cilium upgrade` do?
2. What key fields does `cilium status` report?
3. How do you change config at runtime vs persist via Helm?
4. What does `cilium connectivity test` validate?
5. Name three common install failure modes in Kubernetes.
6. How do you check kube-proxy replacement status?
7. What BPF metrics does `cilium bpf metrics list` expose?
