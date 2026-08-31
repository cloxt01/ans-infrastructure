# Monitoring Flow

## Tujuan

Dokumen ini menjelaskan alur pengumpulan metrik dari perangkat dan server hingga ditampilkan pada dashboard monitoring.

---

## Gambaran Umum

Sistem monitoring menggunakan Prometheus sebagai pengumpul metrik. Data diperoleh dari server Linux melalui Node Exporter dan dari perangkat MikroTik melalui SNMP Exporter. Seluruh metrik kemudian divisualisasikan menggunakan Grafana.

---

## Komponen

| Komponen | Fungsi |
|----------|--------|
| Node Exporter | Menyediakan metrik server Linux |
| SNMP Exporter | Mengambil metrik dari perangkat jaringan melalui SNMP |
| Prometheus | Mengumpulkan dan menyimpan metrik |
| Grafana | Menampilkan dashboard monitoring |
---

## Monitoring Flow

```text
                    +----------------+
                    |     Grafana    |
                    +-------▲--------+
                            │ Query
                            │
                    +-------┴--------+
                    |   Prometheus   |
                    +---▲--------▲---+
                        │        │
                  Scrape│        │Scrape
                        │        │
          +-------------+        +-------------+
          │                                  │
+---------┴---------+              +---------┴---------+
|  Node Exporter    |              |   SNMP Exporter   |
+---------▲---------+              +---------▲---------+
          │                                  │
          │                                  │ SNMP
          │                                  │
+---------┴---------+              +---------┴---------+
|   Linux Server    |              | MikroTik Router   |
+-------------------+              +-------------------+
```

---

## Alur Monitoring

1. Node Exporter mengumpulkan metrik dari server Linux.
2. SNMP Exporter mengambil metrik dari perangkat MikroTik menggunakan SNMP.
3. Prometheus melakukan *scrape* ke seluruh exporter sesuai interval yang ditentukan.
4. Prometheus menyimpan metrik ke dalam time-series database.
5. Grafana melakukan query ke Prometheus untuk menampilkan dashboard.

---

## Flow Berdasarkan Perangkat

### Server Linux

```text
Linux Server
      │
      ▼
Node Exporter
      │
      ▼
Prometheus
      │
      ▼
Grafana
```

### MikroTik

```text
MikroTik
      │
      ▼
SNMP
      │
      ▼
SNMP Exporter
      │
      ▼
Prometheus
      │
      ▼
Grafana
```

---

## Monitoring Targets

| Target | Collector |
|---------|-----------|
| Linux Server | Node Exporter |
| MikroTik | SNMP Exporter |
| Prometheus | Self Monitoring |
| Grafana | Prometheus |

---


## Catatan

- Prometheus melakukan pengambilan metrik (pull model) ke seluruh exporter.
- Grafana tidak mengumpulkan data secara langsung, melainkan melakukan query ke Prometheus.
- Node Exporter hanya digunakan untuk server Linux.
- SNMP Exporter digunakan untuk perangkat jaringan yang mendukung SNMP.