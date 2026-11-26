#!/bin/bash
# Environment setup and log check for lab

echo "Starting lab environment check..."
mkdir -p ./logs
uname -a > ./logs/system_info.txt
df -h >> ./logs/system_info.txt

echo "System info saved to ./logs/system_info.txt"
