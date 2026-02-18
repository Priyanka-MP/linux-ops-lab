#!/bin/bash

LOG_FILE="$(dirname "$0")/../logs/system.log"

echo "===== System Check: $(date) =====" >> $LOG_FILE

CPU=$(top -bn1 | grep "Cpu" | awk '{print $2 + $4}')
echo "CPU Usage: $CPU%" >> $LOG_FILE

MEM=$(free | awk '/Mem/ {printf("%.2f"), $3/$2 * 100}')
echo "Memory Usage: $MEM%" >> $LOG_FILE

DISK=$(df / | awk 'NR==2 {print $5}')
echo "Disk Usage: $DISK" >> $LOG_FILE

echo "=================================" >> $LOG_FILE

