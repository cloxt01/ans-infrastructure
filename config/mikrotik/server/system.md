*mikrotik.server.system*
-----------------------------

<!-- Certificate -->
/certificate add name=ca-cert common-name=ANS-CA key-usage=key-cert-sign,crl-sign
/certificate sign ca-cert name=ca-cert
/certificate set [find name=ca-cert] trusted=yes

/certificate add name=server common-name=ansradius.id key-usage=digital-signature,key-encipherment,tls-server
/certificate sign server ca=ca-cert name=server-cert

/certificate add name=client common-name=ansradius.id key-usage=tls-client
/certificate sign client ca=ca-cert name=client-cert

/certificate export-certificate ca-cert
/certificate export-certificate server-cert
/certificate export-certificate client-cert export-passphrase=Ans@172_VPN


<!-- Scheduler -->
/system scheduler add name=ans-cloudflare-ddns-scheduler \
interval=00:01:00 \
policy=read,write,test,sensitive \
on-event="/system script run ans-cloudflare-ddns"
/system script add name=ans-cloudflare-ddns policy=read,write,policy,test,sensitive source="<COPY_SCRIPT_BELOW>"
<!-- Scripts -->


```bash
:local zoneID \"<YOUR_ZONE_ID>\"
:local token \"<YOUR_API_TOKEN>\"
:local matchName \"<YOUR_DOMAIN>\"

# ===== AMBIL IP PUBLIK DARI IP CLOUD =====
:local routerIP [/ip cloud get public-address]
:log info (\"Router IP (Public) : \".$routerIP)

# ===== AMBIL SEMUA DNS RECORD =====
:local result [/tool fetch url=(\"https://api.cloudflare.com/client/v4/zones/\".\$zoneID.\"/dns_records?per_page=100\") http-method=get http-header-field=(\"Authorization: Bearer \".\$token.\",Content-Type: application/json\") output=user as-value]

:local data [:deserialize from=json value=(\$result->\"data\")]
:local records (\$data->\"result\")

# ===== LOOP SEMUA RECORD =====
:foreach record in=\$records do={
    :local rid (\$record->\"id\")
    :local rname (\$record->\"name\")
    :local rtype (\$record->\"type\")
    :local rip (\$record->\"content\")

    :if ((\$rtype = \"A\") && ([:find \$rname \$matchName] != nil)) do={

        :if (\$rip != \$routerIP) do={
            :log warning (\$rname.\" -> IP berbeda (\".\$rip.\" != \".\$routerIP.\"). Update...\")

            :local body (\"{\\\"content\\\":\\\"\".\$routerIP.\"\\\"}\")

            :local updateResult [/tool fetch url=(\"https://api.cloudflare.com/client/v4/zones/\".\$zoneID.\"/dns_records/\".\$rid) http-method=patch http-header-field=(\"Authorization: Bearer \".\$token.\",Content-Type: application/json\") http-data=\$body output=user as-value]

            :log info (\$rname.\" updated.\")
        } else={
            :log info (\$rname.\" IP sudah sama. Skip.\")
        }
    }
}"
```