
#!/bin/bash
# Author: Tanmay Maheshwari
# Purpose: Display system information report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"
echo "Name: Tanmay Maheshwari"
echo "Roll Number: 2601660027"
echo "Date: $(date)"
echo ""

echo "CPU INFORMATION:"
lscpu | grep -E 'Model name|CPU\(s\)' | head -2

echo ""
echo "MEMORY INFORMATION:"
free -h | awk 'NR==2 {print "Total Memory: "$2"\nUsed Memory: "$3}'

echo ""
echo "TOP 3 PROCESSES BY CPU USAGE:"
ps aux --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
