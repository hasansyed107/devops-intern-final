# Grafana Loki & Promtail Setup

## Start the Stack
    docker compose -f monitoring/docker-compose.yaml up -d

## Labels Applied
- job="nginx-app"
- container (Docker container name)
- service="web"

## LogQL Queries Verified
1. Stream all logs: {job="nginx-app"}
2. Isolate non-200 errors after hitting /missing: {job="nginx-app"} |= "404"

## Troubleshooting
- Mounted /var/run/docker.sock read-only into Promtail so docker_sd_configs discovers containers automatically.
