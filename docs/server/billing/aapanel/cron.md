# Cron Job

1. Billing Scheduler

- type: Shell Script
- interval: 1 menit
- command: /usr/bin/php /www/wwwroot/ansradius.id/cron/scheduler.php >> /www/wwwroot/ansradius.id/logs/cron.log 2>&1

2. Backup Database
- type: Database Backup
- Period: Harian
- Jam: 01:00 WIB
- Retensi: 7 hari
- Destinasi: Google Drive
