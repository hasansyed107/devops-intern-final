#!/bin/sh
set -eu

echo "=== Host Environment Report ==="
echo "User: $(id -un) (UID: $(id -u))"
echo "Hostname: $(uname -n)"
echo "Kernel: $(uname -r)"
echo "Date (ISO-8601): $(date -u +"%Y-%m-%dT%H:%M:%SZ")"
echo "--- Disk Usage ---"
df -h
echo "--- Memory Usage ---"
if command -v free >/dev/null 2>&1; then
  free -h
else
  vm_stat
fi
echo "--- Docker Daemon Status ---"
if command -v docker >/dev/null 2>&1 && docker info >/dev/null 2>&1; then
  echo "Docker daemon: running"
else
  echo "Docker daemon: stopped or unreachable"
fi
