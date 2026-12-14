#!/usr/bin/env bash

set -Eeuo pipefail

# CyberNest OS
# MX Linux baseline setup
# Intended for the dedicated Builder VM

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

log() {
    printf '[CyberNest] %s\n' "$*"
}

fail() {
    printf '[ERROR] %s\n' "$*" >&2
    exit 1
}

trap 'printf "[ERROR] Setup failed at line %s\n" "$LINENO" >&2' ERR

# ==================================================
# 1. Environment validation
# ==================================================

[[ "$EUID" -eq 0 ]] || fail "Run this script as root."

[[ "${1:-}" == "--builder" ]] || \
    fail "Usage: sudo bash setup.sh --builder"

[[ -f /etc/os-release ]] || \
    fail "Cannot identify the operating system."

source /etc/os-release

[[ "${ID:-}" == "mx" ]] || \
    fail "This script requires MX Linux."

[[ "$(uname -m)" == "x86_64" ]] || \
    fail "Unsupported architecture."

[[ "$(ps -p 1 -o comm=)" == "systemd" ]] || \
    fail "The system must boot using systemd."

[[ "$(hostname -s)" == "cybernest-builder" ]] || \
    fail "This script is intended for cybernest-builder."

cd "$PROJECT_DIR"

# ==================================================
# 2. Required file validation
# ==================================================

REQUIRED_FILES=(
    "packages.txt"
    "configs/apache2/ports.conf"
    "configs/apache2/cybernest-servername.conf"
    "configs/mariadb/99-cybernest.cnf"
)

for file in "${REQUIRED_FILES[@]}"; do
    [[ -f "$file" ]] || fail "Missing file: $file"
done

log "Environment validation completed."

# ==================================================
# 3. Prevent automatic service startup
# ==================================================

POLICY="/usr/sbin/policy-rc.d"
POLICY_CREATED=0

cleanup() {
    if [[ "$POLICY_CREATED" -eq 1 ]]; then
        rm -f "$POLICY"
    fi
}

trap cleanup EXIT

if [[ -e "$POLICY" || -L "$POLICY" ]]; then
    fail "Existing policy-rc.d detected. Review it manually."
fi

printf '#!/bin/sh\nexit 101\n' > "$POLICY"
POLICY_CREATED=1
chmod 755 "$POLICY"

# ==================================================
# 4. Install required packages
# ==================================================

log "Updating package index..."

apt-get update

mapfile -t PACKAGES < <(
    sed 's/\r$//' packages.txt |
    sed 's/#.*//' |
    awk '{$1=$1; if (NF) print}'
)

[[ "${#PACKAGES[@]}" -gt 0 ]] || \
    fail "Package list is empty."

log "Installing required packages..."

DEBIAN_FRONTEND=noninteractive \
    apt-get install -y "${PACKAGES[@]}"

# ==================================================
# 5. Stop and disable lab services
# ==================================================

log "Disabling automatic lab service startup..."

systemctl disable --now apache2.service
systemctl disable --now mariadb.service

# ==================================================
# 6. Back up original configurations
# ==================================================

BACKUP_DIR="/var/backups/cybernest/$(date +%Y%m%d-%H%M%S)"

install -d -m 700 "$BACKUP_DIR"

cp -a /etc/apache2/ports.conf \
    "$BACKUP_DIR/apache2-ports.conf"

if [[ -f /etc/mysql/mariadb.conf.d/99-cybernest.cnf ]]; then
    cp -a /etc/mysql/mariadb.conf.d/99-cybernest.cnf \
        "$BACKUP_DIR/"
fi

if [[ -f /etc/apache2/conf-available/cybernest-servername.conf ]]; then
    cp -a /etc/apache2/conf-available/cybernest-servername.conf \
        "$BACKUP_DIR/"
fi

# ==================================================
# 7. Configure Apache
# ==================================================

log "Applying Apache configuration..."

install -m 644 \
    configs/apache2/ports.conf \
    /etc/apache2/ports.conf

install -m 644 \
    configs/apache2/cybernest-servername.conf \
    /etc/apache2/conf-available/cybernest-servername.conf

a2enconf cybernest-servername

apache2ctl configtest

# ==================================================
# 8. Configure MariaDB
# ==================================================

log "Applying MariaDB configuration..."

install -m 644 \
    configs/mariadb/99-cybernest.cnf \
    /etc/mysql/mariadb.conf.d/99-cybernest.cnf

# ==================================================
# 9. Prepare CyberNest directories
# ==================================================

log "Preparing CyberNest directories..."

install -d -m 755 /opt/cybernest
install -d -m 755 /usr/local/share/cybernest

# ==================================================
# 10. Validate baseline
# ==================================================

log "Validating baseline configuration..."

for service in apache2.service mariadb.service; do

    if systemctl is-active --quiet "$service"; then
        fail "$service is still running."
    fi

    STATE="$(systemctl is-enabled "$service" 2>/dev/null || true)"

    [[ "$STATE" == "disabled" ]] || \
        fail "$service is not disabled: $STATE"

done

dpkg --audit
apt-get check

log "Firewall status:"
ufw status verbose

# ==================================================
# 11. Completion
# ==================================================

log "Baseline setup completed."
log "Configuration backup: $BACKUP_DIR"
log "Lab services are stopped and disabled."
log "Firewall policy requires further integration."
log "Runtime testing is required before remastering."
