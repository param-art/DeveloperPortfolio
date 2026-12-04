#!/usr/bin/env bash
# ==============================================================================
# Script Name   : sysinfo.sh
# Description   : Workstation diagnostic summary report
# Author        : param-art (Roll No: DEV-2024-001)
# Course Outcome: CO2 - Shell Scripting & Automation
# ==============================================================================

set -eo pipefail

# 1. Header with Name, Roll No, and Current Date
echo "======================================================================"
echo "               DEVELOPER WORKSTATION SYSTEM REPORT                    "
echo "======================================================================"
echo "Author Name    : param-art"
echo "Roll / ID No.  : DEV-2024-001"
echo "Generated On   : $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "Hostname       : $(hostname)"
echo "----------------------------------------------------------------------"

# 2. CPU Model and Number of Cores
echo "[+] CPU Information:"
CPU_MODEL=$(lscpu | grep -E "^Model name:" | sed -e 's/Model name:[[:space:]]*//' | head -1)
[ -z "$CPU_MODEL" ] && CPU_MODEL=$(grep -m1 "model name" /proc/cpuinfo | cut -d: -f2 | xargs)
CPU_CORES=$(lscpu | grep -E "^CPU\(s\):" | awk '{print $2}' | head -1)

echo "    CPU Model   : ${CPU_MODEL:-Unknown CPU}"
echo "    Total Cores : ${CPU_CORES:-1}"
echo ""

# 3. Total and Used Memory (using free -h and awk)
echo "[+] Memory Utilization:"
MEM_TOTAL=$(free -h | awk '/^Mem:/ {print $2}')
MEM_USED=$(free -h | awk '/^Mem:/ {print $3}')
MEM_AVAIL=$(free -h | awk '/^Mem:/ {print $7}')

echo "    Total Memory: $MEM_TOTAL"
echo "    Used Memory : $MEM_USED"
echo "    Available   : $MEM_AVAIL"
echo ""

# 4. Top 3 Processes by CPU Usage (using ps, sort, head)
echo "[+] Top 3 Processes by CPU Usage:"
printf "    %-8s %-12s %-8s %-8s %s\n" "PID" "USER" "%CPU" "%MEM" "COMMAND"
echo "    --------------------------------------------------------"
ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -n 4 | tail -n 3 | while read -r line; do
    printf "    %s\n" "$line"
done

echo ""
# 5. Required Footer Message
echo "======================================================================"
echo "Report generated successfully."
echo "======================================================================"
