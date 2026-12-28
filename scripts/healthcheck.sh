#!/bin/sh
set -eu

TARGET_URL="${1:-http://localhost:8080}"
HEALTH_URL="${TARGET_URL%/}/healthz"

HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$HEALTH_URL" || echo "000")

if [ "$HTTP_STATUS" -eq 200 ]; then
  echo "OK: $HEALTH_URL returned HTTP 200"
  exit 0
else
  echo "FAIL: $HEALTH_URL returned HTTP $HTTP_STATUS" >&2
  exit 1
fi
