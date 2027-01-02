#!/bin/bash
# Morning health check for UBU01
report="$HOME/health-check.txt"

{
  echo "Health check on $(hostname) - $(date)"
  echo "--- Uptime ---"
  uptime
  echo "--- Disk / ---"
  df -h /
  echo "--- Memory ---"
  free -h
  echo "--- Services ---"
  for s in ssh cron; do
    echo "$s: $(systemctl is-active $s)"
  done
} > "$report"

cat "$report"
