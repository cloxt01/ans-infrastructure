# Network Topology

## Tujuan

Dokumen ini menjelaskan hubungan antar perangkat jaringan, server, dan layanan yang digunakan pada infrastruktur ISP.

## Gambaran Umum

<img width="3923" height="2700" alt="Game Selection Process Flow-2026-08-06-211105" src="https://github.com/user-attachments/assets/e93170da-3370-4a59-b336-2c9093223264" />

## Komponen

| Komponen | Fungsi |
| --- | --- |
| Internet | Koneksi dari ISP upstream |
| MikroTik Server | Gateway utama menuju seluruh server |
| MikroTik Distribusi | Gateway utama menuju pelanggan PPPoE |
| AS | Linux Bridge (Access Switch) yang menghubungkan VM ke jaringan internal tanpa port fisik |
| CS | Linux Bridge (Core Switch) yang terhubung langsung ke interface fisik host sebagai jalur utama ke jaringan |
| PPPoE Server | Sistem PPPoE untuk pelanggan |
| PPPoE Client | Perangkat pelanggan yang terhubung ke server |
| VM Nginx | Web server |
| VM Database | MySQL untuk ans_radius |
| VM Monitoring | Prometheus dan Grafana |
| VM Radius | FreeRADIUS dan MySQL untuk radius_db |

## Alur Autentikasi PPPoE

<img width="6148" height="780" alt="Cloud Record Update Flow-2026-08-06-213502" src="https://github.com/user-attachments/assets/e30672f5-48ec-4452-be54-5011ff83115f" />

## Alur Akses Billing

<img width="4027" height="901" alt="Cloud Record Update Flow-2026-08-06-214124" src="https://github.com/user-attachments/assets/4171bf48-9dfb-4c13-8b23-f18e8c60f4f7" />

## Alur Monitoring

<img width="3511" height="780" alt="Cloud Record Update Flow-2026-08-06-214658" src="https://github.com/user-attachments/assets/ed6a06d6-7518-42b9-a96a-1fa201a436ee" />

## VPN
<img width="3668" height="2205" alt="Cloud Record Update Flow-2026-08-06-215308" src="https://github.com/user-attachments/assets/a2940393-cd7a-417c-b8b8-ba8c1d7adca6" />

## Ketergantungan Antar Service

| Service | Service Terkait | Perangkat |
| --- | --- | --- |
| Billing | MySQL (ans_radius), Nginx | VM Nginx |
| Radius | MySQL (radius_db), FreeRADIUS | VM Radius |
| Monitoring | Node Exporter, SNMP Exporter, Prometheus, Grafana | VM Monitoring |
| PPPoE | PPPoE Server | MikroTik Distribusi |
| VPN | OpenVPN Server | MikroTik Server |


