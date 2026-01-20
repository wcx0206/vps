#!/usr/bin/env bash
set -euo pipefail

log() {
    printf '%s %s\n' "$(date -u +"%Y-%m-%dT%H:%M:%SZ")" "$*"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log "create beszel workspace"
mkdir -p /beszel
cp "${SCRIPT_DIR}/docker-compose.yml" /beszel/docker-compose.yml

log "enter beszel directory and run compose"
cd /beszel
docker compose up -d