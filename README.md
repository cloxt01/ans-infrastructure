# ANS Infrastructure

Repository ini berisi dokumentasi infrastruktur ANS, termasuk arsitektur jaringan, alamat IP, konfigurasi service, dan catatan operasional.

## Isi Repository

```text
.
├── config/              # Contoh konfigurasi service dan perangkat
├── docs/                # Dokumentasi arsitektur, server, dan operasi
├── CHANGELOG.md         # Catatan perubahan per tanggal
└── README.md            # Pintu masuk utama repository
```

## Mulai dari sini

1. Baca [docs/architecture/network-topology.md](docs/architecture/network-topology.md) untuk memahami hubungan antar perangkat.
2. Baca [docs/architecture/ip-addressing.md](docs/architecture/ip-addressing.md) untuk melihat skema IP yang dipakai.
3. Buka dokumentasi server di folder [docs/server](docs/server) jika ingin melihat detail tiap VM.
4. Lihat konfigurasi service di folder [config](config) jika ingin menerapkan setup yang sesuai.

## Ringkasan Sistem

- MikroTik Server menangani gateway, routing, firewall, NAT, dan OpenVPN.
- MikroTik CCR2116 menangani distribusi jaringan pelanggan dan PPPoE.
- VM Billing menangani aplikasi billing.
- VM Database menyimpan database aplikasi dan radius.
- VM Radius menjalankan FreeRADIUS.
- VM Monitoring menjalankan Prometheus, Grafana, Node Exporter, dan SNMP Exporter.

## Referensi Utama

- [docs/architecture/billing.md](docs/architecture/billing.md)
- [docs/architecture/radius-flow.md](docs/architecture/radius-flow.md)
- [docs/architecture/monitoring-flow.md](docs/architecture/monitoring-flow.md)
- [docs/operations/backups.md](docs/operations/backups.md)
- [CHANGELOG.md](CHANGELOG.md)

## Catatan

- Seluruh server memakai IP statis.
- Jika ada perubahan topologi atau alamat IP, update dokumentasi terkait di repo ini.
