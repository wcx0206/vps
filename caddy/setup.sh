# ...existing code...
#!/usr/bin/env bash
set -euo pipefail

log() {
    printf '%s %s\n' "$(date -u +"%Y-%m-%dT%H:%M:%SZ")" "$*"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CADDYFILE_SOURCE="${SCRIPT_DIR}/Caddyfile"
CADDYFILE_DEST="/etc/caddy/Caddyfile"

log "updating apt cache"
sudo apt-get update -y

log "installing prerequisites"
sudo apt-get install -y debian-keyring debian-archive-keyring apt-transport-https curl

log "installing caddy"
if ! command -v caddy &> /dev/null; then
    sudo apt-get install -y caddy
else
    log "caddy already installed"
fi

if [[ ! -f "${CADDYFILE_SOURCE}" ]]; then
    log "caddyfile not found at ${CADDYFILE_SOURCE}"
    exit 1
fi

log "copying caddyfile"
sudo cp "${CADDYFILE_SOURCE}" "${CADDYFILE_DEST}"
sudo chown root:root "${CADDYFILE_DEST}"
sudo chmod 644 "${CADDYFILE_DEST}"

log "enabling and starting caddy service"
sudo systemctl enable caddy
sudo systemctl restart caddy

log "caddy deployment completed"