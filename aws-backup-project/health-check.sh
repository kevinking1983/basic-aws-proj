#!/bin/bash

echo "===== System Health Check ====="

echo "CPU Usage:"
top -bn1 | grep "Cpu"

echo "Memory Usage:"
free -h

echo "Disk Usage:"
df -h

echo "Running Services:"
systemctl list-units --type=service --state=running | head

echo "Health check completed."
