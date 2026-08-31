*mikrotik.client.radius*
----------------------------

/radius add service=ppp address=<RADIUS_SERVER_IP> secret=<YOUR_SECRET> protocol=udp authentication-port=1812 accounting-port=1813 require-message-authentication=no
