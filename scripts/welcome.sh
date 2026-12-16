#!/bin/bash
# Default status jika perintah cyberlab belum tersedia
status="Status lab belum tersedia"
# Mengambil status lab jika cyberlab sudah terpasang
if command -v cyberlab >/dev/null 2>&1; then
    if result=$(timeout 3 cyberlab status 2>/dev/null) && [ -n "$result" ]; then
        status="$result"
    fi
fi
# Isi informasi welcome screen
message="<b>Selamat datang di CyberNest OS!</b>

Halo, $USER!

<b>Status Lab:</b>
$status

<b>Etika Penggunaan Lab:</b>
Gunakan sistem sesuai tujuan praktikum.
Jangan mengganggu pengguna lain atau mengakses sistem
tanpa izin.

<b>Bantuan:</b>
Jika mengalami kendala, hubungi pendamping
atau asisten lab dan lihat dokumentasi proyek."

# Menyiapkan tampilan popup
args=(
    --title="CyberNest OS"
    --text="$message"
    --button="Mulai:0"
    --center
    --width=760
    --height=220
)

# Menampilkan logo jika file tersedia
if [ -f /usr/local/share/cybernest/logo/cybernest-logo.png ]; then
    args+=(--image=/usr/local/share/cybernest/logo/cybernest-logo.png)
fi

# Menampilkan popup
yad "${args[@]}"
