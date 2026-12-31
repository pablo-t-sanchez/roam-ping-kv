#!/bin/sh
set -eu
QUIET=0
[ "${1:-}" = "-q" ] && QUIET=1
HOST="${ROAM_HOST:-192.168.1.1}"
LIMIT="${ROAM_MAX_MS:-40}"
RTT=$(ping -c 1 -W 1 "$HOST" 2>/dev/null | awk -F'time=' 'NF>1{print int($2)}')
RTT=${RTT:-999}
[ "$QUIET" -eq 0 ] && printf "host=%s rtt_ms=%s over_limit=%s\n" "$HOST" "$RTT" "$([ "$RTT" -gt "$LIMIT" ] && echo 1 || echo 0)"
exit 0