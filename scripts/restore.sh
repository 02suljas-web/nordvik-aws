#!/bin/bash
set -e
umask 077

# Hämta säkerhetskopian från S3
aws s3 cp s3://nordvik-backup-2026/nordvik-backup.sql \
/tmp/nordvik-restore.sql

# Återställ till separat testdatabas
mysql -h nordvik-db.chw2aa2o0tf0.eu-north-1.rds.amazonaws.com \
-P 3306 -u admin -p --ssl \
nordvik_restore < /tmp/nordvik-restore.sql

echo "Restore successful"
