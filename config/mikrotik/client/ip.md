*mikrotik.server.ip*
----------------

<!-- IP DNS -->
/ip dns set servers=8.8.8.8,8.8.4.4 allow-remote-requests=yes


<!-- IP Pool -->
/ip pool add name=ANSPOOL ranges=<POOL_RANGE>
/ip pool add name=ANSPOOL-ISOLIR ranges=<POOL_ISOLIR_RANGE>

<!-- IP Firewall -->
/ip firewall address-list 
add list=ANSPOOL_ISOLIR \
    address=<POOL_ISOLIR_RANGE>
/ip firewall address-list 
add list=ANS-WEBISOLIR \
    address=<WEB_ISOLIR_ADDRESS>

/ip firewall filter
add chain=forward \
    src-address-list=ANSPOOL_ISOLIR \
    dst-address-list=!ANS-WEBISOLIR \
    protocol=udp \
    dst-port=!53 \
    action=drop \
    comment="ANSISOLIR"
/ip firewall filter
add chain=forward \
    src-address-list=ANSPOOL_ISOLIR \
    dst-address-list=!ANS-WEBISOLIR \
    protocol=tcp \
    action=drop \
    comment="ANSISOLIR"

/ip firewall nat add chain=dstnat src-address-list=ANSPOOL_ISOLIR dst-address-list=!ANS-WEBISOLIR protocol=tcp dst-port=80,443 action=redirect to-ports=8097 comment="ANSISOLIR"

<!-- IP Web Proxy -->

/ip proxy set enabled=yes port=8097
/ip proxy access \
add local-port=8097 dst-host=!<WEB_ISOLIR_ADDRESS> action=redirect action-data=<WEB_ISOLIR_ADDRESS> comment="DENY OTHER THAN THE ISOLIR IP THAT GOES TO THE WEB PROXY BY ANS"