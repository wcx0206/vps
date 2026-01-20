#!/usr/bin/env bash
set -euo pipefail

log() {
    printf '%s %s\n' "$(date -u +"%Y-%m-%dT%H:%M:%SZ")" "$*"
}

DATA_DIR="/memos-data"

log "prepare deploy memos"

if ! command -v docker &> /dev/null; then
    log "docker not found, please install docker first"
    exit 1
fi

mkdir -p "${DATA_DIR}"

if docker ps -a --format '{{.Names}}' | grep -qx "memos"; then
    log "memos container already exists, removing it"
    docker rm -f memos
fi

log "start deploying memos container"
docker run -d \
  --name memos \
  --publish 127.0.0.1:5230:5230 \
  --volume /memos-data:/var/opt/memos \
  --restart always \
  neosmemo/memos:stable

log "memos deployed successfully"