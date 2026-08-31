# Mikrotik Server - Interface

## Tujuan

Dokumen ini menjelaskan fungsi setiap interface pada MikroTik Server yang digunakan sebagai gateway jaringan server dan OpenVPN Server.

---

## Physical Interfaces

| Interface | Tipe | Fungsi | Status |
|-----------|------|--------|--------|
| ether1-SERVER | Ethernet | Uplink ke jaringan server | Active |
| sfp-sfpplus1 | SFP+ | Trunk/Uplink ke Core Network | Active |

---

## Bridge

| Bridge | Fungsi | Member |
|--------|--------|--------|
| bridge1 | Bridge jaringan server | ether1, ether2, ether3, ether4, ether5, ether6, ether7, ether8, ether9, ether10 |

---

## VLAN

| VLAN | Fungsi |
|------|--------|
| RAJEG | VLAN menuju site Rajeg |

---

## VPN Interfaces

| Interface | Fungsi |
|-----------|--------|
| <ovpn-ans_billing> | OpenVPN Client Billing |
| <ovpn-ans_ccr2116> | OpenVPN Client CCR2116 |
| <ovpn-ans_db> | OpenVPN Client Database |
| <ovpn-ans_monitor> | OpenVPN Client Monitoring |
| <ovpn-ans_radius> | OpenVPN Client Radius |


---

## Loopback

| Interface | Fungsi |
|-----------|--------|
| lo | Loopback Interface |

---

## Diagram

```text
                     Internet
                         │
                         ▼
                   MikroTik Server
                         │
                +--------+--------+
                │                 │
           bridge1          sfp-sfpplus1
                │                 │
         Jaringan Server      VLAN RAJEG
                │
      +---------+---------+
      │         │         │
   Billing   Radius   Monitoring
      │
      └───────────────┐
                      │
                 OpenVPN Server
                      │
      ┌───────────────┼───────────────┐
      │               │               │
  CCR2116         Database       Monitoring
```

---

## Catatan

- `bridge1` merupakan jaringan utama seluruh server.
- `sfp-sfpplus1` digunakan sebagai trunk menuju jaringan distribusi.
- `ovpn-in` merupakan OpenVPN Server yang menerima koneksi dari perangkat remote.
- Setiap interface `<ovpn-*>` merepresentasikan koneksi VPN yang sedang aktif.
- `lo` digunakan sebagai loopback interface.