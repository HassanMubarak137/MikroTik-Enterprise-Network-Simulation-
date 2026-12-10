# Lab 02: Enterprise Network Segmentation (Router-on-a-Stick & Managed Switch VLANs)

## 🎯 Objective
Segment the corporate network into four isolated broadcast domains (employees, Servers, CCTV, and Guests) using IEEE 802.1Q VLANs across a MikroTik Router (`Master-Router`) and a Managed Switch (`Master-Switch`) connected via a single Trunk link.

## 🗺️ Network Topology
![Topology](topology.png)

## 📊 VLAN Architecture Design

| VLAN ID | Name | Department | Subnet | Gateway & DNS | Switch Port (Access) |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **VLAN 10** | `vlan10-Employees` | Corporate Staff | `192.168.10.0/24` | `192.168.10.1` | `ether2` |
| **VLAN 20** | `vlan20-Servers` | Internal Servers | `192.168.20.0/24` | `192.168.20.1` | `ether3` |
| **VLAN 30** | `vlan30-CCTV` | Surveillance Cameras | `192.168.30.0/24` | `192.168.30.1` | `ether4` |
| **VLAN 40** | `vlan40-Guests` | Guests & Volunteers | `192.168.40.0/24` | `192.168.40.1` | `ether5` |

## 🛠️ Implementation Summary
- **Router-on-a-Stick (`Master-Router`):** Created four VLAN sub-interfaces on `ether2-Trunk-To-Switch`, assigned dedicated gateways, and deployed isolated DHCP servers pointing clients to internal DNS.
- **Managed Switch (`Master-Switch`):** Configured Bridge VLAN Filtering (`802.1Q`). Configured `ether1` as a **Tagged (Trunk)** port carrying all 4 VLANs, and `ether2–ether5` as **Untagged (Access)** ports with respective PVIDs.

![Switch VLAN Table](switch-vlan-table.png)

## ✅ Verification
Confirmed via DHCP Leases and client connectivity tests that each department workstation automatically receives an IP address from its designated VLAN subnet and reaches the internet.
![DHCP Leases Proof](proof-dhcp.png)
