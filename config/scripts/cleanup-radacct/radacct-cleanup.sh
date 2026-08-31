
#!/bin/bash

CONFIG="/opt/scripts/radacct-cleanup.conf"
LOG_FILE="/var/log/radacct-cleanup.log"

if [ ! -f "$CONFIG" ]; then
    echo "Config tidak ditemukan"
    exit 1
fi

source "$CONFIG"

echo "===== $(date '+%F %T') START =====" >> "$LOG_FILE"

mysql \
-h "$DB_HOST" \
-u "$DB_USER" \
-P "$DB_PORT" \
-p"$DB_PASS" \
"$DB_NAME" <<EOF >> "$LOG_FILE" 2>&1

DELETE FROM radacct
WHERE acctstoptime IS NOT NULL
AND acctstoptime < NOW() - INTERVAL $RETENTION_DAYS DAY;

EOF

if [ $? -eq 0 ]; then
    echo "$(date '+%F %T') Cleanup berhasil" >> "$LOG_FILE"
else
    echo "$(date '+%F %T') Cleanup gagal" >> "$LOG_FILE"
fi

echo "===== END =====" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"
