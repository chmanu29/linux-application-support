#!/bin/bash

SOURCE="logs"
DEST="backups"
DATE=$(date +%Y%m%d_%H%M%S)

tar -czf "$DEST/logs_backup_$DATE.tar.gz" "$SOURCE"

if [ $? -eq 0 ]; then
    echo "Backup created successfully!"
else
    echo "Backup failed!"
fi
