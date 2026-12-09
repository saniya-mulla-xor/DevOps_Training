#!/bin/bash

echo "===== OS DETAILS ====="
cat /etc/os-release

echo ""
echo "===== RAM STATISTICS ====="
free -h

echo ""
echo "===== MOUNTED DISKS ====="
df -hT

