*mikrotik.server.ppp*
----------------

<!-- PPP Profile -->
/ppp profile add name=ANS-VPN local-address=22.0.0.1 remote-address=ANS-VPN

<!-- PPP Secret -->
/ppp secret add name=ans_radius password=<YOUR_PASSWORD> profile=ANS-VPN service=ovpn
/ppp secret add name=ans_billing password=<YOUR_PASSWORD> profile=ANS-VPN service=ovpn
/ppp secret add name=ans_db password=<YOUR_PASSWORD> profile=ANS-VPN service=ovpn
/ppp secret add name=ans_ccr2116 password=<YOUR_PASSWORD> profile=ANS-VPN service=ovpn
