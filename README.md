# DevOps Intern Final Assessment

**Author:** Syed Ahmed Mubasirudin  
**Date:** 2026-12-28  
![CI Pipeline](https://github.com)

## Architecture Overview
    [GitHub (feature/* -> PR -> main)]
           |
           v
    [GitHub Actions: lint -> build -> test -> publish]
           |
           v
    [GitHub Container Registry (ghcr.io/hasansyed107/devops-intern-final)]
           |
           v
    [HashiCorp Nomad + Consul (/healthz check)]
           |
           v
    [Promtail -> Grafana Loki -> Grafana Explore]

## Prerequisites
- Docker 27.x
- HashiCorp Nomad 1.8.x & Consul 1.19.x
- ShellCheck 0.10.0

## Quick Start (< 10 Commands)
    git clone https://github.com/hasansyed107/devops-intern-final.git
    cd devops-intern-final
    docker build --build-arg BUILD_SHA=$(git rev-parse --short HEAD) -t devops-intern-final:local ./app
    docker run -d --name web -p 8080:8080 devops-intern-final:local
    ./scripts/healthcheck.sh http://localhost:8080
    docker compose -f monitoring/docker-compose.yaml up -d

## Task Verification
- **Task 1 (Git):** Incremental conventional commits on feature/pipeline-setup, merged via PR, tagged v1.0.0.
- **Task 2 (Scripts):** scripts/sysinfo.sh and scripts/healthcheck.sh pass shellcheck with executable bits tracked in Git.
- **Task 3 (Container):** Built on nginx:1.27.3-alpine (~43 MB), running as UID 101 (nginx), serving / and /healthz on port 8080.
- **Task 4 (CI):** Four-stage GitHub Actions workflow gating image publication on shellcheck, hadolint, and live container healthchecks.
- **Task 5 (Nomad):** Parameterized nomad/nginx-app.nomad.hcl with 100 MHz CPU, 64 MB RAM, Consul /healthz checks, and rolling auto_revert = true.
- **Task 6 (Loki):** Promtail scrapes Docker socket logs with job, container, and service labels into Loki; verified via LogQL {job="nginx-app"} |= "404".

## Troubleshooting
1. **Non-root NGINX permission denied on /var/run/nginx.pid:** Redirected pid and all *_temp_path directives to /tmp in app/nginx.conf so the unprivileged nginx user starts cleanly.
2. **Git executable bit preservation across OS:** Used git update-index --chmod=+x so Linux GitHub Actions runners execute ./scripts/healthcheck.sh without permission errors.
3. **GHCR private package pull failure in Nomad:** Set package visibility to Public in GitHub Container Registry settings so Nomad nodes pull without static credentials.

## Known Limitations
- Traffic is served over plain HTTP without TLS termination.
- Nomad and Loki run as single-node local instances rather than high-availability multi-node clusters.
- Loki uses local filesystem storage instead of durable object storage (e.g., Azure Blob Storage or S3).
