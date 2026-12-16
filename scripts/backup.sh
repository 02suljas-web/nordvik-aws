#!/bin/bash
set -e
set -o pipefail
umask 077

# Säkerhetskopiering av Nordvik-databasen
mysqldump -h nordvik-db.chw2aa2o0tf0.eu-north-1.rds.amazonaws.com \
-P 3306 -u wpuser -p --ssl --single-transaction \
nordvik > /tmp/nordvik-backup.sql

# Ladda upp säkerhetskopian till S3
aws s3 cp /tmp/nordvik-backup.sql \
s3://nordvik-backup-2026/nordvik-backup.sql

# Kontrollera säkerhetskopians integritet
sha256sum /tmp/nordvik-backup.sql

aws s3 cp s3://nordvik-backup-2026/nordvik-backup.sql - | sha256sum
