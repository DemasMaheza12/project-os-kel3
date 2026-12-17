#!/usr/bin/env bash

# CyberNest OS - Security Check Tool
# Pemeriksaan keamanan dasar tanpa mengubah konfigurasi.

PASS=0
WARN=0
FAIL=0

pass() { echo "[AMAN] $1"; PASS=$((PASS + 1)); }
warn() { echo "[PERINGATAN] $1"; WARN=$((WARN + 1)); }
fail() { echo "[GAGAL] $1"; FAIL=$((FAIL + 1)); }

echo "========================================"
echo "       CYBERNEST OS SECURITY CHECK"
echo "========================================"
echo "Hostname : $(hostname)"
echo "Tanggal  : $(date '+%Y-%m-%d %H:%M:%S')"
echo

# 1. Firewall
echo "[1] PEMERIKSAAN FIREWALL"
if ufw status 2>/dev/null | grep -q "Status: active"; then
    pass "UFW firewall aktif."
else
    fail "UFW firewall tidak aktif atau tidak dapat diperiksa."
fi
echo

# 2. Mode layanan
echo "[2] PEMERIKSAAN MODE LAB"
APACHE=$(systemctl is-active apache2 2>/dev/null || true)
MARIADB=$(systemctl is-active mariadb 2>/dev/null || true)

echo "Apache  : $APACHE"
echo "MariaDB : $MARIADB"

if [[ "$APACHE" == "inactive" && "$MARIADB" == "inactive" ]]; then
    pass "Daily Mode terdeteksi."
elif [[ "$APACHE" == "active" && "$MARIADB" == "active" ]]; then
    pass "Lab Mode terdeteksi."
else
    warn "Status Apache dan MariaDB tidak konsisten."
fi
echo

# 3. Isolasi layanan lokal
echo "[3] PEMERIKSAAN ISOLASI LAYANAN"

check_local_service() {
    local service="$1"
    local port="$2"

    if ! systemctl is-active --quiet "$service" 2>/dev/null; then
        echo "$service: tidak aktif, pemeriksaan dilewati."
        return
    fi

    local listeners
    listeners=$(ss -lntH 2>/dev/null | awk -v p=":$port" '$4 ~ (p "$") {print $4}')

    if [[ -z "$listeners" ]]; then
        warn "$service aktif, tetapi port $port tidak ditemukan."
    elif echo "$listeners" | grep -Ev '^(127\.0\.0\.1:|\[::1\]:)' >/dev/null; then
        fail "$service berpotensi terbuka di luar localhost: $listeners"
    else
        pass "$service hanya listening pada localhost."
    fi
}

check_local_service apache2 80
check_local_service mariadb 3306
echo

# 4. Layanan jaringan tambahan
echo "[4] PEMERIKSAAN LAYANAN JARINGAN"

for service in smbd nmbd nfs-server rpcbind rpc-statd avahi-daemon; do
    state=$(systemctl is-active "$service" 2>/dev/null || true)

    if [[ "$state" == "active" ]]; then
        warn "$service sedang aktif; periksa kebutuhan dan aksesnya."
    else
        pass "$service tidak aktif."
    fi
done
echo

# 5. Port jaringan
echo "[5] PEMERIKSAAN PORT JARINGAN"

if command -v ss >/dev/null 2>&1; then
    PORT_COUNT=$(ss -lntuH 2>/dev/null | wc -l)
    echo "Jumlah entri port listening: $PORT_COUNT"

    WILDCARD=$(ss -lntuH 2>/dev/null | awk '$5 ~ /^(0\.0\.0\.0:|\[::\]:|\*:)/')

    if [[ -n "$WILDCARD" ]]; then
        warn "Ditemukan port yang listening pada semua antarmuka:"
        echo "$WILDCARD"
    else
        pass "Tidak ditemukan port wildcard."
    fi
else
    fail "Perintah ss tidak ditemukan."
fi
echo

# Ringkasan
echo "========================================"
echo "             HASIL PEMERIKSAAN"
echo "========================================"
echo "AMAN       : $PASS"
echo "PERINGATAN : $WARN"
echo "GAGAL      : $FAIL"
echo "========================================"
echo "Security Check selesai."
