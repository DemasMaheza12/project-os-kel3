#!/usr/bin/env bash

set -euo pipefail

# CyberNest OS v0.1
# Baseline build automation
# Intended for the Cubic chroot environment

if [[ $EUID -ne 0 ]]; then
    echo "ERROR: This script must run as root."
    exit 1
fi

if [[ "${1:-}" != "--cubic" ]]; then
    echo "ERROR: Run only inside the intended Cubic chroot."
    echo "Usage: bash setup.sh --cubic"
    exit 1
fi

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cd "$PROJECT_DIR"

echo "======================================"
echo " CyberNest OS v0.1 - Baseline Setup"
echo "======================================"

# Prevent services from starting during installation
POLICY="/usr/sbin/policy-rc.d"
POLICY_CREATED=0

cleanup() {
    if [[ "$POLICY_CREATED" -eq 1 ]]; then
        rm -f "$POLICY"
    fi
}

trap cleanup EXIT

if [[ ! -e "$POLICY" && ! -L "$POLICY" ]]; then
    printf '#!/bin/sh\nexit 101\n' > "$POLICY"
    chmod 755 "$POLICY"
    POLICY_CREATED=1
fi

# Update package index
echo "[1/5] Updating package index..."
apt-get update

# Install baseline packages
echo "[2/5] Installing baseline packages..."

mapfile -t PACKAGES < <(
    grep -Ev '^[[:space:]]*(#|$)' packages.txt
)

DEBIAN_FRONTEND=noninteractive \
    apt-get install -y "${PACKAGES[@]}"

# Apply Apache configuration
echo "[3/5] Configuring Apache..."

install -m 644 configs/apache2/ports.conf \
    /etc/apache2/ports.conf

install -m 644 configs/apache2/cybernest-servername.conf \
    /etc/apache2/conf-available/cybernest-servername.conf

a2enconf cybernest-servername

# Apply MariaDB configuration
echo "[4/5] Configuring MariaDB..."

install -m 644 configs/mariadb/99-cybernest.cnf \
    /etc/mysql/mariadb.conf.d/99-cybernest.cnf

systemctl disable apache2 mariadb

# Validate baseline configuration
echo "[5/5] Validating baseline..."

mkdir -p /run/lock/apache2 /run/apache2

apache2ctl configtest
systemctl is-enabled apache2 mariadb || true
dpkg --audit
apt-get check

echo "======================================"
echo " Baseline setup commands completed."
echo " Review validation output before build."
echo "======================================"
