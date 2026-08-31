*mikrotik.client.interface*
----------------------------


/interface ovpn-client add \
connect-to=<VPN_SERVER_IP> \
port=1194 \
mode=ip \
protocol=tcp \
user=xxx \
password=<YOUR_PASSWORD> \
profile=default \
auth=sha512 \
verify-server-certificate=yes \
cipher=aes128-cbc \
comment="ANS-VPN"