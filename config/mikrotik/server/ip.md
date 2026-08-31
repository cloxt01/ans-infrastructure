*mikrotik.server.ip*
----------------

<!-- IP Cloud -->
/ip cloud set update-time=yes ddns-update-interval=1m ddns-enabled=yes

<!-- IP DNS -->
/ip dns set servers=8.8.8.8,8.8.4.4 allow-remote-requests=yes

<!-- IP Address -->
/ip address add address=192.168.10.1 network=192.168.10.0/24

<!-- IP Pool -->
/ip pool add name=ANS-VPN ranges=22.0.0.2-22.0.0.10

<!-- IP Firewall -->
/ip firewall nat add chain=dstnat dst-port=34686,80,443,887,8080 in-interface=RAJEG protocol=tcp action=dst-nat to-addresses=192.168.10.170 comment="ANSRADIUS"
/ip firewall nat add chain=dstnat dst-port=3000 in-interface=RAJEG protocol=tcp action=dst-nat to-addresses=192.168.10.169 comment="ANSRADIUS-MONITORING"

