#!/usr/bin/env bash
set -euo pipefail

log() {
    printf '%s %s\n' "$(date -u +"%Y-%m-%dT%H:%M:%SZ")" "$*"
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPTS_DIR="${SCRIPT_DIR}"
STATUS_DIR="${SCRIPT_DIR}/.init_status"

mkdir -p "${STATUS_DIR}"

# move steps
# 1. ssh
# 2. get vaultwarden data from cloud (if any)
# 3. get memos data from cloud (if any)

declare -ar STEPS=(
    "docker"
    "vaultwarden"
    "memos"
    "beszel"
    "caddy"
)

log "starting VPS initialization"
for step in "${STEPS[@]}"; do
    script_path="${SCRIPTS_DIR}/${step}/setup.sh"
    status_file="${STATUS_DIR}/${step}.done"

    if [[ -f "${status_file}" ]]; then
        log "skip -> ${step} (already completed)"
        continue
    fi

    if [[ ! -x "$script_path" ]]; then
        log "setup script for ${step} not found or not executable at ${script_path}"
        exit 1
    fi

    log " execute -> ${step}"
    "$script_path"
    printf '%s\n' "$(date -u +"%Y-%m-%dT%H:%M:%SZ")" > "${status_file}"
done

log "VPS initialization completed"