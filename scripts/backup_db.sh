#!/usr/bin/env bash
set -euo pipefail

BACKUP_DIR="/var/backups/db"
DB_NAME="db_16602"
TS="$(date +%Y%m%d_%H%M%S)"
OUT_FILE="${BACKUP_DIR}/${DB_NAME}_${TS}.sql.gz"

mkdir -p "$BACKUP_DIR"
mysqldump "$DB_NAME" | gzip > "$OUT_FILE"
gzip -t "$OUT_FILE"
echo "BACKUP VALID: $OUT_FILE"
