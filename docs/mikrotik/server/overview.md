# MikroTik Server

## Informasi

| Item | Nilai |
|------|--------|
| Hostname | ROUTER SERVER |
| Platform | MikroTik RouterOS |
| Peran | Server Gateway |
| Status | Production |

---

## Gambaran Umum

MikroTik Server merupakan router gateway yang menghubungkan seluruh jaringan server dengan Internet. Router ini menyediakan konektivitas untuk layanan internal, mengelola routing dan firewall, serta menjadi OpenVPN Server bagi perangkat dan server yang memerlukan akses ke jaringan internal.

Router ini tidak menjalankan layanan PPPoE, tetapi berfungsi sebagai pusat komunikasi antar server dan router distribusi melalui jaringan VPN.

---

## Tanggung Jawab

- Internet Gateway
- Static Routing
- Firewall
- Network Address Translation (NAT)
- OpenVPN Server
- VLAN Management
- Server Network Gateway

---

## Topologi

```text
                    Internet
                        │
                        ▼
               +------------------+
               | MikroTik Server  |
               +------------------+
                  │            │
                  │            │
             bridge1      OpenVPN Server
                  │            │
      ┌───────────┼────────────┴────────────┐
      │           │            │            │
 Billing      Database     Radius     Monitoring
```

---

## Service

| Service | Status | Keterangan |
|---------|--------|------------|
| Routing | Enabled | Routing jaringan server |
| Firewall | Enabled | Filter lalu lintas jaringan |
| NAT | Enabled | Akses Internet server |
| OpenVPN Server | Enabled | VPN antar server dan router |
| VLAN | Enabled | Segmentasi jaringan |
| Bridge | Enabled | Jaringan internal server |

---

## Ketergantungan

| Layanan | Fungsi |
|---------|--------|
| Internet | Koneksi ke jaringan publik |
| Server Infrastruktur | Billing, Radius, Database, Monitoring |
| OpenVPN Client | Router distribusi dan server remote |

---
