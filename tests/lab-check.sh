#!/usr/bin/env bash

# CyberNest OS - pemeriksaan lab lokal (PASS/FAIL)
#
# Pemakaian : bash tests/lab-check.sh
# Mode terdeteksi otomatis:
#   - Apache dan MariaDB mati  -> pemeriksaan kondisi Daily Mode
#   - Apache dan/atau MariaDB berjalan -> pemeriksaan kondisi Lab Mode
#
# Pemeriksaan ini TIDAK membuktikan isolasi dari VM lain. Bagian itu diuji
# manual (lihat docs/lab-local.md, bagian "Uji dari VM lain").

DVWA_URL="http://127.0.0.1/DVWA"
FAILS=0

pass() { printf '[PASS] %s\n' "$*"; }
fail() { printf '[FAIL] %s\n' "$*"; FAILS=$((FAILS + 1)); }
info() { printf '[INFO] %s\n' "$*"; }

# Alamat lokal listener TCP pada port tertentu (satu per baris).
listeners() {
    ss -Hltn "sport = :$1" 2>/dev/null | awk '{print $4}'
}

# Gagal jika ada listener yang bukan loopback pada port $1.
check_loopback_only() {
    local port="$1" label="$2" addr bad=0 found=0
    while read -r addr; do
        [[ -n "$addr" ]] || continue
        found=1
        case "$addr" in
            127.*:*|\[::1\]:*) ;;
            *) bad=1; fail "$label port $port mendengarkan pada $addr (bukan loopback)" ;;
        esac
    done < <(listeners "$port")
    if [[ "$found" -eq 1 && "$bad" -eq 0 ]]; then
        pass "$label port $port hanya pada loopback"
    elif [[ "$found" -eq 0 ]]; then
        fail "$label port $port tidak mendengarkan"
    fi
}

apache_active=0; maria_active=0
systemctl is-active --quiet apache2.service && apache_active=1
systemctl is-active --quiet mariadb.service && maria_active=1

# --- Pemeriksaan umum ---------------------------------------------------

for svc in apache2 mariadb; do
    state="$(systemctl is-enabled "$svc.service" 2>/dev/null || true)"
    if [[ "$state" == "disabled" ]]; then
        pass "$svc.service tidak aktif otomatis saat boot"
    else
        fail "$svc.service status boot: ${state:-tidak diketahui} (seharusnya disabled)"
    fi
done

[[ -f /var/www/html/DVWA/index.php ]] && pass "Berkas DVWA tersedia" || fail "Berkas DVWA tidak ditemukan"

if [[ -r /var/www/html/DVWA/config/config.inc.php ]]; then
    pass "Konfigurasi DVWA dapat dibaca"
elif [[ -f /var/www/html/DVWA/config/config.inc.php ]]; then
    info "Konfigurasi DVWA ada (tidak dapat dibaca oleh user ini, normal)"
else
    fail "config.inc.php tidak ada"
fi

# --- Daily Mode ---------------------------------------------------------

if [[ "$apache_active" -eq 0 && "$maria_active" -eq 0 ]]; then
    info "Mode terdeteksi: Daily (layanan lab mati)"
    for port in 80 443 3306; do
        if [[ -z "$(listeners "$port")" ]]; then
            pass "Tidak ada listener pada port $port"
        else
            fail "Ada listener pada port $port saat Daily Mode"
        fi
    done

# --- Lab Mode -----------------------------------------------------------

else
    info "Mode terdeteksi: Lab (layanan berjalan)"
    [[ "$apache_active" -eq 1 ]] && pass "Apache berjalan" || fail "Apache tidak berjalan"
    [[ "$maria_active" -eq 1 ]] && pass "MariaDB berjalan" || fail "MariaDB tidak berjalan"

    check_loopback_only 80 Apache
    [[ -z "$(listeners 443)" ]] && pass "Tidak ada listener TLS (443)" || check_loopback_only 443 "Apache TLS"
    check_loopback_only 3306 MariaDB

    code="$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "$DVWA_URL/login.php")"
    [[ "$code" == "200" ]] && pass "DVWA login.php menjawab HTTP $code" || fail "DVWA login.php menjawab HTTP ${code:-000}"

    if curl -s --max-time 5 "$DVWA_URL/login.php" | grep -qi "Damn Vulnerable"; then
        pass "Halaman login DVWA dimuat"
    else
        fail "Isi halaman login DVWA tidak sesuai"
    fi

    code="$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "$DVWA_URL/.git/HEAD")"
    [[ "$code" == "404" ]] && pass ".git tidak terekspos (HTTP $code)" || fail ".git menjawab HTTP ${code:-000}"

    # Layanan tidak boleh menjawab pada alamat IP non-loopback milik mesin ini.
    for ip in $(hostname -I 2>/dev/null); do
        [[ "$ip" == *:* ]] && ip="[$ip]"
        if curl -s -o /dev/null --max-time 3 "http://$ip/DVWA/login.php"; then
            fail "Apache menjawab pada alamat $ip"
        else
            pass "Apache tidak menjawab pada alamat $ip"
        fi
    done
fi

# --- Ringkasan ----------------------------------------------------------

echo
if [[ "$FAILS" -eq 0 ]]; then
    echo "Hasil: SEMUA PASS"
    exit 0
fi
echo "Hasil: $FAILS pemeriksaan FAIL"
exit 1
