#!/bin/bash

echo "===================================="
echo "       LINUX HEALTH CHECK"
echo "===================================="

# 1. Hostname
echo ""
echo "1. HOSTNAME:"
hostname

# 2. OS Version
echo ""
echo "2. OS VERSION:"
grep PRETTY_NAME /etc/os-release | cut -d '"' -f2

# 3. Kernel Version
echo ""
echo "3. KERNEL VERSION:"
uname -r

# 4. CPU Usage
echo ""
echo "4. CPU USAGE:"
top -bn2 -d 1 | grep "Cpu(s)" | tail -1 | \
awk '{print "CPU Usage: " 100-$8 "%"}'

# 5. Memory Usage
echo ""
echo "5. MEMORY USAGE:"
free -h

# 6. Disk Usage
echo ""
echo "6. DISK USAGE:"
df -h

# 7. Top 5 Processes
echo ""
echo "7. TOP 5 PROCESSES (CPU):"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

# 8. Mounted Filesystems
echo ""
echo "8. MOUNTED FILESYSTEMS:"
findmnt

# 9. IP Address
echo ""
echo "9. IP ADDRESS:"
hostname -I

# 10. Uptime
echo ""
echo "10. SYSTEM UPTIME:"
uptime -p

echo ""
echo "===================================="
echo "       HEALTH CHECK COMPLETED"
echo "===================================="
