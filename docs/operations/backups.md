# Backups

## VM BILLING - Backup Database

### Overview
- Lokasi : aaPanel > Cron Job > Backup Database
- Jadwal: 01:00 WIB
- Periode: Harian
- Retensi: 7 hari
- Destinasi: Google Drive 

### Source Database : 
- admin@192.168.10.169:3306 [ans_radius] - VM ANSRADIUS-DB
- admin@192.168.10.171:3306 [radius_db] - VM ANSRADIUS-RADIUS

### Daftar Database yang di-backup:
- ans_radius
- radius_db