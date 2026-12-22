#!/bin/bash

LOG_FILE="$(dirname "$0")/health-checker.log"

if [ "$#" -eq 0 ]; then
    echo "Usage: $0 <URL1> [URL2 ...]"
    exit 1
fi

overall_status=0

for url in "$@"; do
    http_code=$(curl -L -sS -o /dev/null \
        --connect-timeout 5 --max-time 10 \
        -w "%{http_code}" "$url" 2>/dev/null)

    timestamp=$(date '+%Y-%m-%d %H:%M:%S')

    if [[ "$http_code" =~ ^2[0-9][0-9]$ ]]; then
        result="UP"
        message="HTTP $http_code"
    else
        result="DOWN"
        message="HTTP $http_code or connection failure"
        overall_status=1
    fi

    echo "[$timestamp] $url : $result ($message)" | tee -a "$LOG_FILE"
done

exit "$overall_status"
