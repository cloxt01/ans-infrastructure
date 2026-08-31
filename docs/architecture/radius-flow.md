# Radius Flow

## Tujuan

Dokumen ini menjelaskan alur autentikasi PPPoE menggunakan FreeRADIUS.

---

## Gambaran Umum

Saat pelanggan melakukan koneksi PPPoE, MikroTik Distribusi mengirimkan permintaan autentikasi ke FreeRADIUS. FreeRADIUS memverifikasi kredensial pelanggan melalui database, kemudian mengembalikan hasil autentikasi ke MikroTik.

---

## Komponen

| Komponen | Fungsi |
|----------|--------|
| PPPoE Client | Perangkat pelanggan yang melakukan autentikasi |
| MikroTik Distribusi | Menjalankan layanan PPPoE dan meneruskan permintaan RADIUS |
| VM Radius | Menjalankan layanan FreeRADIUS |
| Radius Database | Menyimpan data autentikasi dan atribut RADIUS |

---

## Authentication Flow

```text
PPPoE Client
      │
      │ Username & Password
      ▼
MikroTik Distribusi
      │
      │ Access-Request
      ▼
VM Radius (FreeRADIUS)
      │
      │ Query User
      ▼
Radius Database
      │
      │ User Found
      ▼
VM Radius
      │
      │ Access-Accept / Access-Reject
      ▼
MikroTik Distribusi
      │
      ▼
PPPoE Client
```

---

## Authentication Process

1. PPPoE Client mengirimkan username dan password.
2. MikroTik Distribusi menerima permintaan autentikasi.
3. MikroTik mengirimkan paket **Access-Request** ke FreeRADIUS.
4. FreeRADIUS memeriksa data pengguna pada database.
5. Jika autentikasi berhasil, FreeRADIUS mengirim **Access-Accept** beserta atribut RADIUS yang diperlukan.
6. Jika gagal, FreeRADIUS mengirim **Access-Reject**.
7. MikroTik mengizinkan atau menolak koneksi pelanggan berdasarkan respons dari FreeRADIUS.

---

## RADIUS Packet Flow

| Paket | Arah | Keterangan |
|--------|------|------------|
| Access-Request | MikroTik → FreeRADIUS | Permintaan autentikasi |
| Access-Accept | FreeRADIUS → MikroTik | Autentikasi berhasil |
| Access-Reject | FreeRADIUS → MikroTik | Autentikasi gagal |
| Accounting-Start | MikroTik → FreeRADIUS | Sesi dimulai |
| Accounting-Interim | MikroTik → FreeRADIUS | Update penggunaan sesi |
| Accounting-Stop | MikroTik → FreeRADIUS | Sesi berakhir |

---

## Dependency

```text
PPPoE Client
        │
        ▼
MikroTik Distribusi
        │
        ▼
FreeRADIUS
        │
        ▼
Radius Database
```

---

## Catatan

- Seluruh autentikasi pelanggan dilakukan melalui protokol RADIUS.
- MikroTik bertindak sebagai RADIUS Client (NAS).
- FreeRADIUS bertindak sebagai Authentication Server & Accounting Server.
- Database digunakan untuk menyimpan data pengguna, grup, atribut, dan informasi accounting.