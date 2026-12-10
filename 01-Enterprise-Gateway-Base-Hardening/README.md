# Lab 01: Enterprise Gateway Base Setup & Hardening

## 🎯 Objective
Configure a MikroTik router as the main headquarters h(Homs) gateway, provide automated IP addressing and internal DNS caching for corporate staff, and apply baseline security hardening.

## 🗺️ Network Topology
![Topology](topology.png)

## 🛠️ Implementation Summary
- **Interface Naming:** Standardized port names (`ether1-WAN`, `ether2-LAN`) for clear operational management.
- **WAN Connectivity:** Configured DHCP Client on the WAN uplink with NAT (`masquerade`) for internet access.
- **LAN & Internal DNS:** Deployed a DHCP Server (`192.168.10.0/24`) pointing clients to the MikroTik router (`192.168.10.1`) as their primary DNS resolver, with upstream forwarding (`8.8.8.8`, `8.8.4.4`) and remote requests enabled.
- **Security Hardening:** Disabled insecure legacy management services (`telnet`, `ftp`, `www`, `api`, `api-ssl`).

## ✅ Verification
Verified full internet connectivity and domain name resolution (`ping www.google.com`) from the client workstation.
![Verification](proof.png)
