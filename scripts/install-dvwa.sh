#!/usr/bin/env bash

set -Eeuo pipefail

# CyberNest OS
# Instalasi lab lokal DVWA (Apache + MariaDB + PHP)
#
# Pemakaian : sudo bash scripts/install-dvwa.sh
# Opsi env  : DVWA_SECURITY_LEVEL=low|medium|high|impossible (default: low)
#             DVWA_SRC=/path/ke/repo/DVWA/lokal (instalasi tanpa internet)
#
# Prasyarat : paket pada packages.txt sudah terpasang.
# Hasil     : DVWA di /var/www/html/DVWA, database terisi, Apache dan MariaDB
#             berhenti dan nonaktif (Daily Mode). Kata sandi database dibuat
#             acak saat instalasi dan TIDAK disimpan di repository.

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

DVWA_REPO="${DVWA_SRC:-https://github.com/digininja/DVWA.git}"
DVWA_TAG="2.5"
DVWA_COMMIT="a96943dc1f52f390ee5df72144660636c4b7dd06"
DVWA_DIR="/var/www/html/DVWA"
DVWA_URL="http://127.0.0.1/DVWA"
DB_NAME="dvwa"
DB_USER="dvwa"
SECURITY_LEVEL="${DVWA_SECURITY_LEVEL:-low}"
MARKER="$DVWA_DIR/.cybernest-dvwa"

log() {
    printf '[CyberNest] %s\n' "$*"
}

fail() {
    printf '[ERROR] %s\n' "$*" >&2
    exit 1
}

TMP_DIR=""
COOKIE_JAR=""

cleanup() {
    systemctl stop apache2.service mariadb.service >/dev/null 2>&1 || true
    [[ -z "$TMP_DIR" ]] || rm -rf "$TMP_DIR"
    [[ -z "$COOKIE_JAR" ]] || rm -f "$COOKIE_JAR"
}

trap 'printf "[ERROR] Instalasi gagal pada baris %s\n" "$LINENO" >&2' ERR
trap cleanup EXIT

# ==================================================
# 1. Validasi lingkungan
# ==================================================

[[ "$EUID" -eq 0 ]] || fail "Jalankan sebagai root: sudo bash scripts/install-dvwa.sh"

[[ -f /etc/os-release ]] || fail "Sistem operasi tidak dapat diidentifikasi."
source /etc/os-release
[[ "${ID:-}" == "mx" ]] || log "PERINGATAN: ID sistem '${ID:-?}', target proyek adalah MX Linux."

[[ "$(uname -m)" == "x86_64" ]] || fail "Arsitektur tidak didukung."

[[ "$(ps -p 1 -o comm=)" == "systemd" ]] || fail "Sistem harus berjalan dengan systemd."

case "$SECURITY_LEVEL" in
    low|medium|high|impossible) ;;
    *) fail "DVWA_SECURITY_LEVEL tidak valid: $SECURITY_LEVEL" ;;
esac

REQUIRED_FILES=(
    "configs/apache2/ports.conf"
    "configs/apache2/cybernest-servername.conf"
    "configs/apache2/cybernest-dvwa.conf"
    "configs/mariadb/99-cybernest.cnf"
    "configs/php/99-cybernest-dvwa.ini"
)

for file in "${REQUIRED_FILES[@]}"; do
    [[ -f "$PROJECT_DIR/$file" ]] || fail "File tidak ditemukan: $file"
done

MISSING=()
for pkg in apache2 mariadb-server php libapache2-mod-php php-mysql php-gd git openssl curl; do
    dpkg -s "$pkg" >/dev/null 2>&1 || MISSING+=("$pkg")
done

[[ "${#MISSING[@]}" -eq 0 ]] || \
    fail "Paket belum terpasang: ${MISSING[*]}  ->  sudo apt install -y ${MISSING[*]}"

if [[ -e "$DVWA_DIR" && ! -f "$MARKER" ]]; then
    fail "$DVWA_DIR sudah ada dan bukan hasil script ini. Periksa manual."
fi

log "Validasi lingkungan selesai."

# ==================================================
# 2. Hentikan layanan dan cadangkan konfigurasi
# ==================================================

systemctl stop apache2.service mariadb.service >/dev/null 2>&1 || true

BACKUP_DIR="/var/backups/cybernest/$(date +%Y%m%d-%H%M%S)-dvwa"
install -d -m 700 "$BACKUP_DIR"

for f in /etc/apache2/ports.conf \
         /etc/apache2/conf-available/cybernest-servername.conf \
         /etc/apache2/conf-available/cybernest-dvwa.conf \
         /etc/mysql/mariadb.conf.d/99-cybernest.cnf; do
    if [[ -f "$f" ]]; then
        cp -a "$f" "$BACKUP_DIR/$(basename "$f")"
    fi
done

# ==================================================
# 3. Terapkan konfigurasi lokal (localhost saja)
# ==================================================

log "Menerapkan konfigurasi Apache, MariaDB, dan PHP..."

install -m 644 "$PROJECT_DIR/configs/apache2/ports.conf" /etc/apache2/ports.conf
install -m 644 "$PROJECT_DIR/configs/apache2/cybernest-servername.conf" \
    /etc/apache2/conf-available/cybernest-servername.conf
install -m 644 "$PROJECT_DIR/configs/apache2/cybernest-dvwa.conf" \
    /etc/apache2/conf-available/cybernest-dvwa.conf
install -m 644 "$PROJECT_DIR/configs/mariadb/99-cybernest.cnf" \
    /etc/mysql/mariadb.conf.d/99-cybernest.cnf

shopt -s nullglob
PHP_CONF_DIRS=(/etc/php/*/apache2/conf.d)
shopt -u nullglob

[[ "${#PHP_CONF_DIRS[@]}" -gt 0 ]] || fail "Direktori konfigurasi PHP untuk Apache tidak ditemukan."

for dir in "${PHP_CONF_DIRS[@]}"; do
    install -m 644 "$PROJECT_DIR/configs/php/99-cybernest-dvwa.ini" "$dir/99-cybernest-dvwa.ini"
done

a2enconf cybernest-servername cybernest-dvwa >/dev/null
apache2ctl configtest

# ==================================================
# 4. Unduh DVWA (versi terkunci) dan pasang
# ==================================================

log "Mengambil DVWA $DVWA_TAG..."

TMP_DIR="$(mktemp -d)"
git -c advice.detachedHead=false clone --quiet --depth 1 --branch "$DVWA_TAG" "$DVWA_REPO" "$TMP_DIR/dvwa"

ACTUAL_COMMIT="$(git -C "$TMP_DIR/dvwa" rev-parse HEAD)"
[[ "$ACTUAL_COMMIT" == "$DVWA_COMMIT" ]] || \
    fail "Commit DVWA tidak cocok ($ACTUAL_COMMIT). Instalasi dibatalkan."

# Folder .git tidak boleh berada di web root.
rm -rf "$TMP_DIR/dvwa/.git"

rm -rf "$DVWA_DIR"
install -d -m 755 "$DVWA_DIR"
cp -a "$TMP_DIR/dvwa/." "$DVWA_DIR/"
chown -R root:root "$DVWA_DIR"

# ==================================================
# 5. Database dan akun khusus DVWA
# ==================================================

log "Menyiapkan database..."

systemctl start mariadb.service

for _ in $(seq 1 30); do
    if mariadb-admin ping --silent >/dev/null 2>&1; then
        break
    fi
    sleep 1
done

mariadb-admin ping --silent >/dev/null 2>&1 || fail "MariaDB tidak merespons."

DB_PASS="$(openssl rand -hex 16)"

mariadb <<SQL
CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`;
CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
CREATE USER IF NOT EXISTS '${DB_USER}'@'127.0.0.1' IDENTIFIED BY '${DB_PASS}';
ALTER USER '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASS}';
ALTER USER '${DB_USER}'@'127.0.0.1' IDENTIFIED BY '${DB_PASS}';
GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'localhost';
GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.* TO '${DB_USER}'@'127.0.0.1';
FLUSH PRIVILEGES;
SQL

# ==================================================
# 6. Konfigurasi DVWA dan hak akses
# ==================================================

cp "$DVWA_DIR/config/config.inc.php.dist" "$DVWA_DIR/config/config.inc.php"

sed -i \
    -e "s|?: 'p@ssw0rd';|?: '${DB_PASS}';|" \
    -e "s|\(default_security_level' \] = getenv('DEFAULT_SECURITY_LEVEL') ?: '\)[a-z]*';|\1${SECURITY_LEVEL}';|" \
    "$DVWA_DIR/config/config.inc.php"

grep -q "?: '${DB_PASS}';" "$DVWA_DIR/config/config.inc.php" || \
    fail "Kata sandi database gagal ditulis ke konfigurasi DVWA."
grep -q "?: '${SECURITY_LEVEL}';" "$DVWA_DIR/config/config.inc.php" || \
    fail "Security level gagal diatur."

chown root:www-data "$DVWA_DIR/config/config.inc.php"
chmod 640 "$DVWA_DIR/config/config.inc.php"

chown www-data:www-data "$DVWA_DIR/hackable/uploads"
chmod 755 "$DVWA_DIR/hackable/uploads"

# ==================================================
# 7. Inisialisasi tabel DVWA melalui localhost
# ==================================================

log "Menginisialisasi tabel DVWA..."

systemctl start apache2.service

for _ in $(seq 1 30); do
    if curl -fsS -o /dev/null "$DVWA_URL/setup.php"; then
        break
    fi
    sleep 1
done

COOKIE_JAR="$(mktemp)"

PAGE="$(curl -fsS -c "$COOKIE_JAR" -b "$COOKIE_JAR" "$DVWA_URL/setup.php")"

TOKEN=""
if [[ "$PAGE" =~ name=[\'\"]user_token[\'\"][[:space:]]+value=[\'\"]([A-Fa-f0-9]+)[\'\"] ]]; then
    TOKEN="${BASH_REMATCH[1]}"
fi

[[ -n "$TOKEN" ]] || fail "Token setup DVWA tidak ditemukan."

RESULT="$(curl -fsS -L -c "$COOKIE_JAR" -b "$COOKIE_JAR" \
    --data-urlencode "create_db=Create / Reset Database" \
    --data-urlencode "user_token=$TOKEN" \
    "$DVWA_URL/setup.php")"

if [[ "$RESULT" != *"Setup successful"* ]]; then
    fail "Pembuatan tabel DVWA gagal. Buka $DVWA_URL/setup.php untuk melihat pesan."
fi

# ==================================================
# 8. Kembalikan ke kondisi Daily Mode
# ==================================================

log "Menghentikan dan menonaktifkan layanan lab..."

systemctl disable --now apache2.service
systemctl disable --now mariadb.service

for service in apache2.service mariadb.service; do
    if systemctl is-active --quiet "$service"; then
        fail "$service masih berjalan."
    fi
    STATE="$(systemctl is-enabled "$service" 2>/dev/null || true)"
    [[ "$STATE" == "disabled" ]] || fail "$service tidak dinonaktifkan: $STATE"
done

# ==================================================
# 9. Penanda instalasi (tanpa kredensial)
# ==================================================

install -d -m 755 /opt/cybernest

cat > /opt/cybernest/lab-install.txt <<INFO
CyberNest OS - Lab lokal
DVWA: $DVWA_TAG ($DVWA_COMMIT)
Lokasi: $DVWA_DIR
Security level awal: $SECURITY_LEVEL
Dipasang: $(date -Is)
INFO

date -Is > "$MARKER"

log "Instalasi lab selesai."
log "Layanan lab berhenti dan nonaktif (Daily Mode)."
log "Konfigurasi dicadangkan di: $BACKUP_DIR"
log "Setelah Lab Mode aktif: $DVWA_URL/login.php  (admin / password)"
