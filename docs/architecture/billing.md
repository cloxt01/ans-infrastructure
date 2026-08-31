# Billing Flow

## Tujuan

Dokumen ini menjelaskan alur komunikasi antara pengguna, aplikasi Billing, database, dan layanan pendukung.

---

## Gambaran Umum

```text
Client
    │
    ▼
VM Nginx
    │
    ▼
Billing Application
    │
    ├────────► Database
    │
    └────────► Radius Database
                     │
                     ▼
                 FreeRADIUS
                     │
                     ▼
              MikroTik PPPoE
```

Sistem Billing digunakan untuk mengelola data pelanggan, paket layanan, tagihan, pembayaran, dan provisioning layanan RADIUS. Seluruh permintaan pengguna diproses oleh aplikasi Billing sebelum disimpan ke database atau diteruskan ke layanan lain.

---

## Komponen

| Komponen | Fungsi |
|----------|--------|
| Client | Browser pengguna |
| VM Nginx | Reverse Proxy dan Web Server |
| Billing Application | Aplikasi Billing |
| Database | Menyimpan data pelanggan, invoice, pembayaran, dan konfigurasi |
| Radius Database | Menyimpan data autentikasi RADIUS |
| FreeRADIUS | Layanan Autentikasi pelanggan PPPoE |

---

## Billing Flow

```text
            Client
               │
        HTTP Request
               │
               ▼
         VM Nginx
               │
               ▼
    Billing Application
        (PHP Native)
        │         │
        │         │
        ▼         ▼
 Database      Radius Database
(ans_radius)    (radius_db)
        │
        ▼
 HTTP Response
        │
        ▼
      Client
```

---

## Provisioning Flow

```text
Administrator
      │
      ▼
Billing Application
      │
      ▼
Radius Database
      │
      ▼
FreeRADIUS
      │
      ▼
MikroTik PPPoE Server
```

---

## Payment Flow

```text
Customer
      │
      ▼
Billing Application
      │
      ▼
Invoice
      │
      ▼
Payment Gateway / Manual Payment
      │
      ▼
Database
      │
      ▼
Invoice Updated
```

---

## Isolation Flow

```text
Scheduler (Daily)
      │
      ▼
Billing Application
      │
      ▼
Due Date? --> No --> No Action
      │
     Yes
      │
      ▼
Isolate User
      │
      ▼
PPPoE User Isolated
```

---

## Catatan

- Seluruh permintaan pengguna diproses melalui aplikasi Billing.
- Data operasional disimpan pada database utama (`ans_radius`).
- Data autentikasi pelanggan disinkronkan ke `radius_db`.
- FreeRADIUS menggunakan `radius_db` sebagai sumber autentikasi.
- Perubahan data pelanggan dilakukan melalui Billing, bukan langsung ke database.