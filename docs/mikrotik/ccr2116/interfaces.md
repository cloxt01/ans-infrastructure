# Mikrotik Distribusi - Interface

## Tujuan

Dokumen ini menjelaskan fungsi setiap interface yang digunakan pada router distribusi.

---

## Physical Interfaces

| Interface | Tipe | Fungsi | Status |
|-----------|------|--------|--------|
| E1-PPPOE KASEMEN | Ethernet | Uplink PPPoE Kasemen | Active |
| E2-PPPOE PADEK | Ethernet | Uplink PPPoE Padek | Active |
| E4-INTERNET | Ethernet | WAN Internet (Cadangan) | Standby |
| SFP1-INTERNET | SFP+ | WAN Internet Utama | Active |
| SFP2-DISTRIBUSI | SFP+ | Uplink Distribusi / Trunk VLAN | Active |

---

## VLAN Interfaces

| Interface | Fungsi |
|-----------|--------|
| PPPOE PADEK | PPPoE Padek |
| PPPOE PIK | PPPoE PIK |
| RAJEG | Site Rajeg |
| VLAN 213 | Jaringan VLAN 213 |
| VLAN HOTSPOT | Hotspot |
| VLAN PLB | Site PLB |
| VLAN PPPOE 11 | PPPoE Area 11 |
| VLAN PPPOE 213 | PPPoE Area 213 |
| vlan1720 | VLAN 1720 |

---

## VPN Interfaces

| Interface | Fungsi |
|-----------|--------|
| ans-ovpn | OpenVPN Client (ANS-VPN) |


---

## Interface Diagram

```text
                   Internet
                       │
                       │
               SFP1-INTERNET
                       │
        ┌──────────────┴──────────────┐
        │        CCR2116              │
        └──────────────┬──────────────┘
                       │
               SFP2-DISTRIBUSI
                       │
         ┌─────────────┼──────────────┐
         │             │              │
    VLAN PLB      VLAN HOTSPOT    VLAN 213
         │             │              │
     PPPoE PLB     Hotspot      PPPoE Area

E1-PPPOE KASEMEN ─────► PPPoE Kasemen
E2-PPPOE PADEK ───────► PPPoE Padek

OpenVPN
    │
    ├── ovpn-out6
    └── remote-2932
```

---

## Catatan

- `SFP1-INTERNET` digunakan sebagai jalur Internet utama.
- `E4-INTERNET` disiapkan sebagai jalur Internet cadangan.
- `SFP2-DISTRIBUSI` berfungsi sebagai trunk menuju jaringan distribusi.
- Setiap interface VLAN merepresentasikan segmen jaringan atau layanan yang berbeda.
- `ans-ovpn` digunakan untuk koneksi VPN ke jaringan ANS.