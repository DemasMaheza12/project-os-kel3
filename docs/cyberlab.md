# CyberLab (Anggota 2)

## Fungsi
Lab DVWA lokal dengan Daily Mode (layanan lab mati) dan Lab Mode (Apache dan MariaDB aktif).

## Lingkungan
MX Linux 25.3, systemd, VirtualBox. Apache 2.4.72, MariaDB 11.8.9, PHP 8.4.28.

## Dependensi
apache2 mariadb-server php libapache2-mod-php php-mysql php-gd php-mbstring php-xml php-curl ufw git

## Instalasi (butuh internet)
Jalankan dari folder repo.

    sudo apt install apache2 mariadb-server php libapache2-mod-php php-mysql php-gd php-mbstring php-xml php-curl ufw git
    sudo systemctl disable --now apache2 mariadb
    sudo cp configs/apache2/ports.conf /etc/apache2/ports.conf
    sudo cp configs/apache2/cybernest-servername.conf /etc/apache2/conf-available/
    sudo cp configs/mariadb/99-cybernest.cnf /etc/mysql/mariadb.conf.d/
    sudo a2enconf cybernest-servername
    sudo git clone https://github.com/digininja/DVWA.git /var/www/html/dvwa
    sudo git -c safe.directory=/var/www/html/dvwa -C /var/www/html/dvwa checkout 5c41a21
    cd /var/www/html/dvwa
    sudo cp config/config.inc.php.dist config/config.inc.php
    sudo chown -R www-data:www-data config hackable/uploads
    sudo systemctl start mariadb apache2
    sudo mariadb -e "CREATE DATABASE dvwa; CREATE USER 'dvwa'@'localhost' IDENTIFIED BY 'p@ssw0rd'; GRANT ALL ON dvwa.* TO 'dvwa'@'localhost';"

Buka http://127.0.0.1/dvwa/setup.php lalu klik Create / Reset Database.
Login bawaan DVWA: admin / password.

Kembali ke folder repo, lalu:

    sudo install -m 755 scripts/cyberlab /usr/local/bin/cyberlab
    sudo ufw default deny incoming
    sudo ufw default allow outgoing
    sudo ufw enable

## Penggunaan
    cyberlab mode lab
    cyberlab status
    cyberlab mode daily

Perintah mode meminta password sudo.

## Lokasi dan hak akses
| Komponen | Lokasi |
|---|---|
| Script | /usr/local/bin/cyberlab (755) |
| Log | /var/log/cyberlab.log |
| DVWA | /var/www/html/dvwa |

## Sumber dan lisensi
DVWA: https://github.com/digininja/DVWA, commit 5c41a21, lisensi GPL-3.0.

## Hasil uji
| Uji | Hasil |
|---|---|
| Apache 127.0.0.1:80 dan MariaDB 127.0.0.1:3306 | Lulus |
| DVWA terbuka di localhost | Lulus |
| cyberlab mode lab, status, mode daily, log | Lulus |
| Setelah reboot: Daily Mode, UFW aktif | Lulus |
| Akses port 80 dan 3306 dari host Windows (host-only, Lab Mode) | Lulus (ditolak) |
| DVWA saat jaringan diputus | Lulus |

## Kendala dan keterbatasan
- Salah ketik pada perintah GRANT sempat menimbulkan error SQL; sudah diperbaiki.
- Samba, NFS, dan rpcbind bawaan masih listen di 0.0.0.0; koneksi masuk ditangani UFW. Perlu ditinjau bersama tim.
- Password database DVWA memakai nilai bawaan; hanya untuk lab lokal.
- Belum diuji pada ISO hasil remaster, UEFI, dan perangkat fisik.
- Instalasi DVWA dan UFW belum masuk setup.sh (koordinasi dengan Anggota 1).

## Pembaruan Integrasi CyberNest OS

Tanggal: 17 Desember 2026.

CyberLab telah diintegrasikan dengan implementasi
DVWA lokal dari Anggota 3 dan Security Check (PR #6).

### Konfigurasi aktual

- URL DVWA: http://127.0.0.1/DVWA/login.php
- Apache: localhost port 80.
- MariaDB: localhost port 3306.
- UFW: aktif.
- Apache dan MariaDB tidak aktif otomatis saat boot.
- Mode default yang ditargetkan: Daily Mode.
- Materi pembelajaran: /usr/share/cybernest/cyberlab/

Prosedur instalasi sebelumnya merupakan dokumentasi
pengembangan awal, bukan instruksi instalasi ulang
pada CyberNest Builder yang sudah terintegrasi.

### Peningkatan CyberLab

- Pemeriksaan firewall sebelum aktivasi Lab Mode.
- Validasi isolasi listener layanan lab.
- Penanganan kegagalan aktivasi layanan.
- Pencatatan aktivitas pergantian mode.
- Kompatibilitas dengan Security Check.

### Pengujian integrasi

| Pengujian | Hasil |
|---|---|
| Aktivasi Lab Mode | Lulus |
| Aktivasi Daily Mode | Lulus |
| CyberLab status | Lulus |
| Apache dan MariaDB localhost-only | Lulus |
| DVWA HTTP 200 | Lulus |
| Akses direktori .git ditolak | Lulus |
| Apache pada alamat non-loopback | Tidak merespons |
| Port lab tertutup pada Daily Mode | Lulus |
| Logging pergantian mode | Lulus |
| Security Check pada Lab Mode | 4 aman, 7 peringatan, 0 gagal |

### Pengujian lanjutan

- Pengujian rollback saat aktivasi gagal.
- Hardening layanan jaringan bawaan.
- Verifikasi Daily Mode setelah reboot versi terbaru.
- Pengujian isolasi antar-VM.
- Pengujian ISO final.
