#!/usr/bin/env bash
# Author: Prince Sharma
# Purpose: Print a compact system information report for the capstone demo.

set -o pipefail

ROLL_NUMBER="${ROLL_NUMBER:-PENDING}"
CPU_MODEL="Unavailable"
CPU_CORES="Unavailable"
MEMORY_SUMMARY="Unavailable"

if command -v lscpu >/dev/null 2>&1; then
  CPU_MODEL="$(lscpu | awk -F: '/^Model name:/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}')"
  CPU_CORES="$(lscpu | awk -F: '
    /^Core\(s\) per socket:/ {gsub(/[[:space:]]/, "", $2); cores=$2}
    /^Socket\(s\):/ {gsub(/[[:space:]]/, "", $2); sockets=$2}
    END {if (cores && sockets) print cores * sockets}
  ')"
  if [[ -z "$CPU_CORES" ]]; then
    CPU_CORES="$(lscpu | awk -F: '/^CPU\(s\):/ {sub(/^[[:space:]]+/, "", $2); print $2 ".* (logical CPUs; core count unavailable)"; exit}')"
  fi
elif [[ -r /proc/cpuinfo ]]; then
  CPU_MODEL="$(awk -F: '/model name/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}' /proc/cpuinfo)"
  CPU_CORES="$(grep -c '^processor' /proc/cpuinfo || true)"
fi

if command -v free >/dev/null 2>&1; then
  MEMORY_SUMMARY="$(free -h | awk '/^Mem:/ {printf "Total: %s | Used: %s | Available: %s", $2, $3, $7}')"
fi

printf '%s\n' '========================================'
printf 'System Information Report\nStudent: Prince Sharma | Roll number: %s\nDate: %s\n' "$ROLL_NUMBER" "$(date '+%Y-%m-%d')"
printf '%s\n' '----------------------------------------'
printf 'CPU model: %s\nCPU cores/threads: %s\nMemory: %s\n' "${CPU_MODEL:-Unavailable}" "${CPU_CORES:-Unavailable}" "${MEMORY_SUMMARY:-Unavailable}"
printf '%s\n' 'Top 3 processes by CPU usage:'
if command -v ps >/dev/null 2>&1; then
  ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
else
  printf '%s\n' 'ps is not available on this system.'
fi
printf '%s\n' '----------------------------------------' 'Report generated successfully.'
