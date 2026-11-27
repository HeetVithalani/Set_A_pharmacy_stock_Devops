#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <path-to-access-log>" >&2
  exit 1
fi

LOG_FILE="$1"

if [[ ! -f "$LOG_FILE" ]]; then
  echo "Error: Log file not found: $LOG_FILE" >&2
  exit 1
fi

TOTAL=$(wc -l < "$LOG_FILE")
HTTP_4XX=$(awk '$2 >= 400 && $2 < 500 {c++} END {print c+0}' "$LOG_FILE")
HTTP_5XX=$(awk '$2 >= 500 && $2 < 600 {c++} END {print c+0}' "$LOG_FILE")

echo "Log file       : $LOG_FILE"
echo "Total requests : $TOTAL"
echo "HTTP 4xx       : $HTTP_4XX"
echo "HTTP 5xx       : $HTTP_5XX"
echo "Top 3 routes   :"
awk '{print $4}' "$LOG_FILE" | sort | uniq -c | sort -nr | head -n 3