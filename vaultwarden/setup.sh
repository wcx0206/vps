#!/usr/bin/env bash
set -euo pipefail

log() {
    printf '%s %s\n' "$(date -u +"%Y-%m-%dT%H:%M:%SZ")" "$*"
}

DATA_DIR="/vw-data"

log "preparing vaultwarden deployment"

if ! command -v docker &> /dev/null; then
    log "docker not found, please install docker first"
    exit 1
fi

mkdir -p "${DATA_DIR}"

if docker ps -a --format '{{.Names}}' | grep -qx "vaultwarden"; then
    log "removing existing vaultwarden container"
    docker rm -f vaultwarden
fi

log "pulling vaultwarden image"
docker pull vaultwarden/server:latest

log "starting vaultwarden container"
docker run --detach --name vaultwarden \
  --env DOMAIN="https://vw.domain.tld" \
  --volume /vw-data/:/data/ \
  --restart unless-stopped \
  --publish 127.0.0.1:8000:80 \
  vaultwarden/server:latest

log "vaultwarden deployment completed"