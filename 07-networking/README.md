# Module 7: Networking & Troubleshooting

## Environment
- OS: Ubuntu Server 24.04.5 LTS
- Virtualization: UTM
- Network Interface: enp0s1
- IPv4 Address: 192.168.64.6/24
- Gateway: 192.168.64.1
- DNS Server: 192.168.64.1
- Network Driver: virtio_net
- MTU: 1500

## 1. Network Interfaces
Commands:
- `ip -br addr`
- `ip addr show enp0s1`
- `ip link show enp0s1`
- `ip -br link`
- `ip -s link show enp0s1`

Verified:
- enp0s1 is UP and LOWER_UP
- Loopback interface is active
- No RX/TX errors or drops

## 2. IP Addressing and Routing
Commands:
- `ip route`
- `ip -4 route show`
- `ip -6 route show`
- `ip route get 8.8.8.8`
- `ip route | grep default`

Verified:
- Default gateway: 192.168.64.1
- IPv4 address: 192.168.64.6
- Local subnet: 192.168.64.0/24
- IPv4 and IPv6 routes are configured

## 3. Connectivity Testing
Commands:
- `ping -c 4 192.168.64.1`
- `ping -c 4 8.8.8.8`
- `ping -c 4 google.com`
- `ping -6 -c 3 google.com`
- `ping -c 3 1.1.1.1`

Verified:
- Gateway reachable
- Internet connectivity works
- DNS resolution works
- IPv6 internet connectivity works
- No packet loss during lab tests

## 4. DNS Troubleshooting
Commands:
- `resolvectl status`
- `cat /etc/resolv.conf`
- `getent hosts google.com`
- `nslookup google.com`
- `dig google.com`
- `dig google.com AAAA`
- `dig @8.8.8.8 google.com`
- `host google.com`

Verified:
- systemd-resolved is active
- DNS server: 192.168.64.1
- Local DNS stub: 127.0.0.53
- External DNS query to Google DNS succeeds
- IPv4 and IPv6 records resolve

## 5. Neighbor Discovery
Commands:
- `ip neigh`
- `ip -6 neigh show`

Verified:
- Gateway MAC address discovered
- IPv4 neighbor state REACHABLE
- IPv6 neighbor state STALE (normal cached state)

## 6. Ports and Socket Troubleshooting
Commands:
- `ss -tuln`
- `ss -tn`
- `ss -ant`
- `ss -s`

Verified:
- SSH listens on port 22
- Local DNS listens on port 53
- CUPS listens on localhost port 631
- Active SSH connection identified
- Socket statistics inspected

## 7. Route Tracing
Command:
- `tracepath 8.8.8.8`

Installed:
- `iputils-tracepath`

Verified:
- Route traced through UTM gateway and ISP
- Some intermediate hops did not reply
- Missing hop responses do not necessarily indicate network failure

## 8. Network Configuration
Commands:
- `networkctl status enp0s1`
- `networkctl list`
- `ls -l /etc/netplan/`
- `sudo cat /etc/netplan/50-cloud-init.yaml`
- `sudo netplan generate`
- `systemctl is-active systemd-networkd`
- `systemctl is-active systemd-resolved`

Verified:
- Interface state: routable and configured
- DHCP IPv4 enabled
- Netplan configuration validated successfully
- systemd-networkd active
- systemd-resolved active

## Troubleshooting Workflow
1. Check interface status and IP address.
2. Verify the default gateway and routing table.
3. Ping the gateway.
4. Test external IP connectivity.
5. Test DNS resolution.
6. Inspect listening sockets and active connections.
7. Check neighbor cache and interface statistics.
8. Review Netplan and network service status.
9. Use tracepath to inspect the network path.

## Key Learning
Practiced Linux network administration, IPv4/IPv6 configuration, DNS diagnostics, routing, connectivity verification, socket inspection, and troubleshooting using standard Linux networking tools.
