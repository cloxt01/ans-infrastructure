*mikrotik.client.ppp*
----------------------------

/ppp profile add name=ANS-VPN comment="DEFAULT BY ANS Radius (DON'T CHANGE IT)"
/ppp profile add name=ANS local-address=<LOCAL_ADDRESS> remote-address=ANSPOOL comment="DEFAULT BY ANS Radius (DON'T CHANGE IT)" only-one=yes
/ppp profile add name=ANS-ISOLIR local-address=<ISOLIR_LOCAL_ADDRESS> remote-address=ANSPOOL-ISOLIR comment="DEFAULT BY ANS Radius (DON'T CHANGE IT)" only-one=yes