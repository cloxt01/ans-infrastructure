# Scheduler

## Application - VM Billing

- Lokasi : aaPanel > Cron Job > Billing Scheduler
- Interval: 1 menit

## CleanUp Radacct - VM Radius

- Lokasi : Cron Job > CleanUp Radacct
- Script: `/opt/scripts/radacct-cleanup.sh`
- Path Config: `/opt/scripts/radacct-cleanup.conf`
- Path Cron Job: `/etc/cron.d/cleanup-radacct-db`
- Interval: 1 menit