# 2026-12-10 22:55:49 by RouterOS 7.25.2
# system id = MSqwNm93kiB
#
/interface bridge
add name=bridge-switch vlan-filtering=yes
/interface ethernet
set [ find default-name=ether2 ] disable-running-check=no name=\
    ether1-Trunk-To-Router
set [ find default-name=ether3 ] disable-running-check=no name=\
    ether2-Access-Employees
set [ find default-name=ether4 ] disable-running-check=no name=\
    ether3-Access-Servers
set [ find default-name=ether5 ] disable-running-check=no name=\
    ether4-Access-CCTV
set [ find default-name=ether6 ] disable-running-check=no name=\
    ether5-Access-Guests
set [ find default-name=ether7 ] disable-running-check=no name=ether6
set [ find default-name=ether8 ] disable-running-check=no name=ether7
set [ find default-name=ether9 ] disable-running-check=no name=ether8
set [ find default-name=ether10 ] disable-running-check=no name=ether9
set [ find default-name=ether11 ] disable-running-check=no name=ether10
set [ find default-name=ether12 ] disable-running-check=no name=ether11
set [ find default-name=ether13 ] disable-running-check=no name=ether12
set [ find default-name=ether14 ] disable-running-check=no name=ether13
set [ find default-name=ether15 ] disable-running-check=no name=ether14
set [ find default-name=ether16 ] disable-running-check=no name=ether15
set [ find default-name=ether17 ] disable-running-check=no name=ether16
set [ find default-name=ether1 ] disable-running-check=no name=mgmt
/ip dhcp-client
add comment=silab-mgmt interface=mgmt name=client1
/system identity
set name=Master-switch
/ip vrf
add comment=silab-mgmt interfaces=mgmt name=vrf-mgmt
/ip service
set ssh vrf=vrf-mgmt
set telnet vrf=vrf-mgmt
set www vrf=vrf-mgmt
set winbox vrf=vrf-mgmt
set api vrf=vrf-mgmt
/interface bridge port
add bridge=bridge-switch interface=ether1-Trunk-To-Router
add bridge=bridge-switch interface=ether2-Access-Employees pvid=10
add bridge=bridge-switch interface=ether3-Access-Servers pvid=20
add bridge=bridge-switch interface=ether4-Access-CCTV pvid=30
add bridge=bridge-switch interface=ether5-Access-Guests pvid=40
/interface bridge vlan
add bridge=bridge-switch tagged=ether1-Trunk-To-Router untagged=\
    ether2-Access-Employees vlan-ids=10
add bridge=bridge-switch tagged=ether1-Trunk-To-Router untagged=\
    ether3-Access-Servers vlan-ids=20
add bridge=bridge-switch tagged=ether1-Trunk-To-Router untagged=\
    ether4-Access-CCTV vlan-ids=30
add bridge=bridge-switch tagged=ether1-Trunk-To-Router untagged=\
    ether5-Access-Guests vlan-ids=40
