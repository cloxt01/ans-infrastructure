*mikrotik.server.interface*
----------------------------

/interface ethernet set ether1 name=ether1-SERVER 
/interface bridge port add bridge=bridge1 interface=ether1

/interface ovpn-server server add \
name=ANS-VPNSERVERA \
certificate=server-crt \
require-client-certificate=no \
default-profile=ANS-VPN \
auth=sha1,sha256,sha512,md5 \
cipher=aes256-cbc,blowfish128,aes128-cbc \
port=1194 \
protocol=tcp
