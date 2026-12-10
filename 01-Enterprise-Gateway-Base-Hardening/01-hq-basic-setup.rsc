# 2026-12-10 04:51:54 by RouterOS 7.25.2
# system id = W+R1ebLSH+L
#
/ip dhcp-server network
add address=192.168.10.0/24 dns-server=192.168.10.1 gateway=192.168.10.1
/ip pool
add name=dhcp_pool0 ranges=192.168.10.20-192.168.10.254
/interface bridge
add disabled=yes name=bridge-LAN
/interface ethernet
set [ find default-name=ether2 ] disable-running-check=no name=eth1-WAN
set [ find default-name=ether3 ] disable-running-check=no name=ethe2-LAN
set [ find default-name=ether4 ] disable-running-check=no name=ether3
set [ find default-name=ether5 ] disable-running-check=no name=ether4
set [ find default-name=ether1 ] disable-running-check=no name=mgmt
/ip address
add address=192.168.10.1/24 interface=ethe2-LAN network=192.168.10.0
/ip dhcp-client
add comment=silab-mgmt interface=mgmt name=client1
add interface=eth1-WAN name=client-takeinternet use-peer-ntp=no
/ip dhcp-server
add address-pool=dhcp_pool0 interface=ethe2-LAN name=dhcp1
/ip dns
set allow-remote-requests=yes servers=8.8.8.8,8.8.4.4
/ip firewall nat
add action=masquerade chain=srcnat out-interface=eth1-WAN
/system identity
set name=Master-Mikrotik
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
/interface bridge port
add bridge=bridge-LAN interface=ethe2-LAN
add bridge=bridge-LAN interface=ether3
add bridge=bridge-LAN interface=ether4
