# Lab 07 — External Connectivity Notes

## Decision matrix

| Requirement | Solution |
|-------------|----------|
| Advertise pod/LB routes to DC router | BGP Control Plane |
| Stable egress IP for SaaS allowlist | Egress Gateway |
| Bare-metal LB IP on LAN | L2 Announcements |

## Exam flashcards

1. What does `exportPodCIDR` do in BGP policy?
2. When is egress gateway preferred over SNAT?
