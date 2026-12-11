# Lab 03: Enterprise Stateful Firewall & Inter-VLAN Access Control

## 🎯 Objective
Implement a zero-trust security posture using MikroTik Stateful Firewall rules to isolate corporate VLANs, restrict router management access, isolate CCTV cameras from the internet, and enforce centralized DNS resolution.

## 🛡️ Security Policy Matrix

| Source VLAN | Destination: Router | Destination: Staff (10) | Destination: Servers (20) | Destination: CCTV (30) | Destination: Internet (WAN) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Staff (VLAN 10)** | ✅ Allowed (Admin) | ✅ Allowed | ✅ Allowed | ✅ Allowed | ✅ Allowed |
| **Servers (VLAN 20)** | ❌ Blocked (DNS Only) | ❌ Blocked | ✅ Allowed | ❌ Blocked | ✅ Allowed |
| **CCTV (VLAN 30)** | ❌ Blocked | ❌ Blocked | ❌ Blocked | ✅ Allowed | ❌ Blocked (Air-gapped) |
| **Guests (VLAN 40)** | ❌ Blocked (DNS Only) | ❌ Blocked | ❌ Blocked | ❌ Blocked | ✅ Allowed |

## 🛠️ Implementation Summary
- **Router Hardening (`Input Chain`):** Restricted administrative access strictly to `vlan10-Staff` and dropped all unauthorized external/internal management attempts.
- **Inter-VLAN Segmentation (`Forward Chain`):** Applied explicit allow rules for authorized business flows followed by a default `Drop All` rule.
- **CCTV Air-Gapping:** Completely blocked `vlan30-CCTV` from initiating outbound internet connections while allowing authorized staff viewing via established/related state tracking.
- **DNS Enforcement (`NAT Redirect`):** Intercepted outbound UDP port 53 requests from all LAN interfaces and redirected them to the router's internal DNS resolver.

![Firewall Rules](firewall-rules.png)

## ✅ Verification
- Confirmed **Guest VLAN** has internet access (`ping google.com`) but is completely blocked from reaching internal servers (`Request timed out`).
- Confirmed **Staff VLAN** maintains full access to internal servers and surveillance cameras.

![Isolation Proof](proof-isolation.png)
