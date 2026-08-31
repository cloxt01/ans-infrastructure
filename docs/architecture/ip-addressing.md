# IP Addressing

## Tujuan

Dokumen ini menjelaskan skema pengalamatan IP yang digunakan pada infrastruktur ANS agar setiap perangkat dan layanan memiliki alamat yang terstruktur dan mudah dikelola.

---

## Network Overview

| Network | Subnet | Keterangan |
|---------|--------|------------|
| Server LAN | <SERVER_LAN_NETWORK> | Jaringan antar host |
| VPN | <VPN_NETWORK> | OpenVPN Tunnel |

## VPN Address

| Hostname | IP Address | Fungsi |
|----------|------------|--------|
| MikroTik Server | <VPN_GATEWAY> | Gateway server |
| VM Radius | <RADIUS_SERVER_IP> | FreeRADIUS |
| VM Billing | <BILLING_SERVER_IP> | Billing application |
| VM Database | <DB_SERVER_IP> | MariaDB |
| VM Monitoring | <MONITORING_SERVER_IP> | Prometheus dan Grafana |
| VM Nginx | <NGINX_SERVER_IP> | Reverse proxy |
---

## Server Address

| Device | Server IP |
|---------|-----------|
| VPN Server / MikroTik Server | <VPN_SERVER_IP> |
| Monitoring Server | <MONITORING_SERVER_IP> |
| Database Server | <DB_SERVER_IP> |
| Nginx Server | <NGINX_SERVER_IP> |
| Radius Server | <RADIUS_SERVER_IP> |

---

## Gateway

| Network | Gateway |
|---------|---------|
| Server LAN | <SERVER_LAN_GATEWAY> |
| VPN | <VPN_GATEWAY> |

---

## DNS

| DNS | Keterangan |
|-----|------------|
| 1.1.1.1 | Cloudflare Primary |
| 8.8.8.8 | Google Secondary |

---
    

## Notes

- Seluruh server menggunakan IP statis.
- Alamat IP tidak boleh diubah tanpa memperbarui dokumentasi.
- Penambahan subnet baru harus dicatat pada dokumen ini.