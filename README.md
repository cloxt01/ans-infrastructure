# ANS Infrastructure

Repository ini berisi dokumentasi **sanitized** dari infrastruktur ANS, termasuk arsitektur jaringan, skema alamat IP, konfigurasi service, dan catatan operasional.

> **⚠️ Sanitized Repository**
>
> Repository ini merupakan versi **sanitized/redacted** yang dibuat untuk keperluan dokumentasi, pembelajaran, portofolio, dan demonstrasi teknis.
> Seluruh informasi sensitif atau spesifik lingkungan produksi telah diubah, disamarkan, atau dihilangkan, termasuk alamat IP publik, credential, secret, hostname/domain tertentu, serta konfigurasi yang bersifat confidential.
>
> Repository ini **tidak merepresentasikan konfigurasi produksi secara identik** dan tidak boleh digunakan sebagai sumber konfigurasi production tanpa penyesuaian dan validasi terlebih dahulu.

## Isi Repository

```text
.
├── config/                 # Contoh konfigurasi service dan perangkat
├── docs/                   # Dokumentasi arsitektur, server, dan operasi
├── CHANGELOG.md            # Catatan perubahan per tanggal
└── README.md               # Pintu masuk utama repository
```

## Mulai dari Sini

1. Baca [docs/architecture/network-topology.md](docs/architecture/network-topology.md) untuk memahami hubungan antar perangkat.
2. Baca [docs/architecture/ip-addressing.md](docs/architecture/ip-addressing.md) untuk melihat skema IP yang digunakan dalam versi sanitized.
3. Buka dokumentasi server di folder [docs/server](docs/server) untuk melihat detail masing-masing VM.
4. Lihat konfigurasi service di folder [config](config) jika ingin memahami atau menerapkan setup yang sesuai dengan lingkungan pengujian.

## Ringkasan Sistem

* **MikroTik Server** menangani gateway, routing, firewall, NAT, dan OpenVPN.
* **MikroTik CCR2116** menangani distribusi jaringan pelanggan dan PPPoE.
* **VM Billing** menangani aplikasi billing.
* **VM Database** menyimpan database aplikasi dan RADIUS.
* **VM RADIUS** menjalankan FreeRADIUS.
* **VM Monitoring** menjalankan Prometheus, Grafana, Node Exporter, dan SNMP Exporter.

## Referensi Utama

* [docs/architecture/billing.md](docs/architecture/billing.md)
* [docs/architecture/radius-flow.md](docs/architecture/radius-flow.md)
* [docs/architecture/monitoring-flow.md](docs/architecture/monitoring-flow.md)
* [docs/operations/backups.md](docs/operations/backups.md)
* [CHANGELOG.md](CHANGELOG.md)

## Catatan Operasional

* Seluruh server menggunakan IP statis dalam lingkungan yang didokumentasikan.
* Jika terdapat perubahan topologi atau skema alamat IP, dokumentasi terkait di repository harus diperbarui.
* Informasi credential, password, API key, private key, token, dan secret **tidak disimpan di repository ini**.
* Detail yang dapat mengidentifikasi atau mengekspos lingkungan produksi telah disanitasi.
* Contoh konfigurasi yang tersedia hanya digunakan sebagai referensi dan perlu disesuaikan sebelum diterapkan pada lingkungan lain.

## Tujuan Repository

Repository ini dibuat untuk mendokumentasikan bagaimana infrastruktur ANS dirancang, dioperasikan, dimonitor, dan dipelihara secara terstruktur, sekaligus menyediakan referensi teknis yang aman untuk pembelajaran dan portofolio tanpa mengekspos informasi sensitif dari lingkungan produksi.
