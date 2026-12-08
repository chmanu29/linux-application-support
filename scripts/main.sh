#!/bin/bash

echo "================================"
echo " LINUX APPLICATION SUPPORT"
echo " MONITORING SYSTEM"
echo "================================"

echo ""
echo "1. SYSTEM MONITORING"
./scripts/system_monitor.sh

echo ""
echo "2. DISK MONITORING"
./scripts/disk_monitor.sh

echo ""
echo "3. SERVICE MONITORING"
./scripts/service_monitor.sh

echo ""
echo "4. LOG MONITORING"
./scripts/log_monitor.sh

echo ""
echo "5. LOG BACKUP"
./scripts/backup.sh

echo ""
echo "================================"
echo " ALL TASKS COMPLETED"
echo "================================"
