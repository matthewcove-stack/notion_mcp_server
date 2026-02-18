#!/usr/bin/env bash
set -euo pipefail
BASE_URL="${DEV_BASE_URL:-http://notion-mcp-server.localtest.me:8080}"
HEALTH_PATH="${HEALTH_PATH:-/health}"

if curl -fsS "${BASE_URL}${HEALTH_PATH}" >/dev/null; then
  echo "OK: ${BASE_URL}${HEALTH_PATH}"
else
  curl -fsS "${BASE_URL}/" >/dev/null
  echo "OK: ${BASE_URL}/ (health endpoint not available)"
fi

