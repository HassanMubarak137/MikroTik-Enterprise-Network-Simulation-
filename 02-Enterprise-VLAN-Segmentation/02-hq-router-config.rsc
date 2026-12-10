# 2026-12-10 22:47:31 by RouterOS 7.25.2
# system id = NKHK3tRylOE
#
/ip dhcp-server network
add address=192.168.10.0/24 dns-server=192.168.10.1 gateway=192.168.10.1
add address=192.168.20.0/24 dns-server=192.168.20.1 gateway=192.168.20.1
add address=192.168.30.0/24 dns-server=192.168.30.1 gateway=192.168.30.1
add address=192.168.40.0/24 dns-server=192.168.40.1 gateway=192.168.40.1
/ip pool
add name=dhcp_pool0 ranges=192.168.10.20-192.168.10.254
add name=dhcp_pool1 ranges=192.168.20.20-192.168.20.254
add name=dhcp_pool2 ranges=192.168.30.20-192.168.30.254
add name=dhcp_pool3 ranges=192.168.40.20-192.168.40.254
/interface ethernet
set [ find default-name=ether2 ] disable-running-check=no name=ether1-WAN
set [ find default-name=ether3 ] disable-running-check=no name=\
    ether2-Trunk-To-Switch
set [ find default-name=ether4 ] disable-running-check=no name=ether3
set [ find default-name=ether5 ] disable-running-check=no name=ether4
set [ find default-name=ether1 ] disable-running-check=no name=mgmt
/interface vlan
add interface=ether2-Trunk-To-Switch name=vlan10-employees vlan-id=10
add interface=ether2-Trunk-To-Switch name=vlan20-Servers vlan-id=20
add interface=ether2-Trunk-To-Switch name=vlan30-CCTV vlan-id=30
add interface=ether2-Trunk-To-Switch name=vlan40-Guests vlan-id=40
/ip address
add address=192.168.10.1/24 interface=vlan10-employees network=192.168.10.0
add address=192.168.20.1/24 interface=vlan20-Servers network=192.168.20.0
add address=192.168.30.1/24 interface=vlan30-CCTV network=192.168.30.0
add address=192.168.40.1/24 interface=vlan40-Guests network=192.168.40.0
/ip dhcp-client
add comment=silab-mgmt interface=mgmt name=client1
add interface=ether1-WAN name=client2-wan
/ip dhcp-server
add address-pool=dhcp_pool0 interface=vlan10-employees name=dhcp1
add address-pool=dhcp_pool1 interface=vlan20-Servers name=dhcp2
add address-pool=dhcp_pool2 interface=vlan30-CCTV name=dhcp3
add address-pool=dhcp_pool3 interface=vlan40-Guests name=dhcp4
/ip dns
set allow-remote-requests=yes servers=8.8.8.8,8.8.4.4
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1-WAN
/system identity
set name=master-router
/ip vrf
add comment=silab-mgmt interfaces=mgmt name=vrf-mgmt
/ip service
set ftp disabled=yes
set ssh vrf=vrf-mgmt
set telnet disabled=yes vrf=vrf-mgmt
set www disabled=yes vrf=vrf-mgmt
set reverse-proxy disabled=yes
set winbox vrf=vrf-mgmt
set api disabled=yes vrf=vrf-mgmt
set api-ssl disabled=yes
