# Lab Lokal CyberNest OS

Dokumentasi fitur lab lokal (Apache, MariaDB, PHP, DVWA) dan materi pembelajaran.

## 1. Deskripsi dan fungsi

Lingkungan latihan cybersecurity yang berjalan sepenuhnya di mesin lokal dan dapat
dipakai offline setelah instalasi. Pada Daily Mode layanan lab mati; pada Lab Mode
(diatur oleh script `cyberlab`) layanan menyala dan DVWA terbuka di
`http://127.0.0.1/DVWA`.

## 2. Dependensi

Paket sudah tercantum pada `packages.txt`: `apache2`, `mariadb-server`, `php`,
`libapache2-mod-php`, `php-mysql` (menyediakan `mysqli`), `php-gd`, `git`, `curl`.
Script juga memerlukan `openssl` (bawaan MX Linux).

DVWA bukan paket APT. Sumber resmi: <https://github.com/digininja/DVWA>, **rilis 2.5**
(commit `a96943dc1f52f390ee5df72144660636c4b7dd06`), lisensi GPL-3.0
(`COPYING.txt` ikut terpasang). Internet hanya diperlukan saat instalasi.

## 3. Berkas pada repository

| Berkas | Fungsi | Lokasi terpasang |
| --- | --- | --- |
| `scripts/install-dvwa.sh` | Pasang dan konfigurasikan DVWA | dijalankan dari repo |
| `configs/apache2/cybernest-dvwa.conf` | Batasi `/DVWA` ke akses lokal | `/etc/apache2/conf-available/` |
| `configs/php/99-cybernest-dvwa.ini` | Pengaturan PHP khusus DVWA (SAPI Apache saja) | `/etc/php/*/apache2/conf.d/` |
| `tests/lab-check.sh` | Pemeriksaan PASS/FAIL | dijalankan dari repo |
| `cyberlab/*.md` | Materi dan panduan etika | disalin ke `/usr/local/share/cybernest/` saat integrasi |

Konfigurasi yang sudah ada (`ports.conf`, `cybernest-servername.conf`,
`99-cybernest.cnf`) dipakai apa adanya dan dipasang ulang oleh script yang sama
dengan `setup.sh` sehingga hasilnya identik.

Hasil instalasi:

| Item | Lokasi |
| --- | --- |
| DVWA | `/var/www/html/DVWA` |
| Konfigurasi DVWA | `/var/www/html/DVWA/config/config.inc.php` |
| Penanda instalasi (tanpa kredensial) | `/opt/cybernest/lab-install.txt` |
| Cadangan konfigurasi | `/var/backups/cybernest/<waktu>-dvwa/` |

## 4. Instalasi

```bash
git clone git@github.com:DemasMaheza12/project-os-kel3.git
cd project-os-kel3
git switch feature/lab-local

# Paket pada packages.txt harus terpasang (lihat pesan error script jika ada yang kurang)
sudo bash scripts/install-dvwa.sh
```

Opsi:

- `DVWA_SECURITY_LEVEL=low|medium|high|impossible` (default `low`)
- `DVWA_SRC=/path/ke/DVWA` untuk instalasi tanpa internet (repo git lokal yang memiliki tag `2.5`)

Script aman dijalankan ulang: DVWA dipasang ulang pada versi terkunci, kata sandi
database dibuat baru, tabel di-reset. Script berhenti jika `/var/www/html/DVWA` ada
tetapi bukan hasil script ini.

### Yang dilakukan script

1. Validasi (root, systemd, x86_64, paket, berkas repo).
2. Hentikan layanan, cadangkan konfigurasi.
3. Pasang konfigurasi localhost (Apache `Listen 127.0.0.1`, MariaDB `bind-address 127.0.0.1`).
4. Ambil DVWA 2.5, **verifikasi commit**, hapus folder `.git` dari web root.
5. Buat database `dvwa` dan akun `dvwa` dengan hak hanya pada `dvwa.*`. Kata sandi
   **acak**, dibuat saat instalasi, ditulis hanya ke `config.inc.php`
   (`root:www-data`, mode `640`). Tidak ada kredensial di repository.
6. Inisialisasi tabel lewat `setup.php` melalui localhost.
7. Hentikan dan nonaktifkan Apache dan MariaDB (Daily Mode).

## 5. Penggunaan

Aktifkan lab lewat `cyberlab mode lab` (milik pemegang script `cyberlab`). Tanpa
script tersebut, secara manual:

```bash
sudo systemctl start mariadb apache2      # masuk Lab Mode
bash tests/lab-check.sh                   # verifikasi
sudo systemctl stop apache2 mariadb       # kembali ke Daily Mode
```

Login DVWA: `http://127.0.0.1/DVWA/login.php`, `admin` / `password` (default publik DVWA,
hanya valid pada lab lokal). Materi ada di `cyberlab/README.md`.

### Antarmuka untuk `cyberlab` dan `setup.sh`

| Hal | Nilai |
| --- | --- |
| Unit layanan | `apache2.service`, `mariadb.service` |
| URL | `http://127.0.0.1/DVWA/login.php` |
| Port | TCP 80 dan 3306, hanya `127.0.0.1` |
| Penanda terpasang | `/opt/cybernest/lab-install.txt` |
| Pemeriksaan | `bash tests/lab-check.sh` (exit 0 = semua PASS) |

Saran integrasi: `setup.sh` memanggil `scripts/install-dvwa.sh` setelah langkah
konfigurasi Apache/MariaDB. Script tidak mengaktifkan firewall dan tidak membuat ISO.
Perubahan `setup.sh` dikoordinasikan dengan System Integrator.

## 6. Hak akses

| Operasi | Hak akses |
| --- | --- |
| Instalasi | root (`sudo`) |
| Kontrol layanan | root (`sudo`) |
| `tests/lab-check.sh` | user biasa |
| `config.inc.php` | `root:www-data`, `640` |
| `hackable/uploads/` | `www-data`, `755` (diperlukan modul File Upload) |

## 7. Catatan keamanan

- PHP `allow_url_include` dan `display_errors` aktif **hanya** untuk Apache (modul
  File Inclusion DVWA). Apache mati pada Daily Mode dan PHP CLI tidak terpengaruh.
- `Require local` pada `/DVWA` menjadi lapisan kedua di atas `Listen 127.0.0.1`.
- DVWA sengaja rentan: jangan buka lab ke jaringan, jangan gunakan port forwarding.
- Folder `hackable/uploads` dapat berisi berkas hasil latihan. Bersihkan sebelum
  membuat ISO.

## 8. Rollback

```bash
sudo systemctl disable --now apache2 mariadb
sudo a2disconf cybernest-dvwa
sudo rm -rf /var/www/html/DVWA /opt/cybernest/lab-install.txt
sudo rm -f /etc/apache2/conf-available/cybernest-dvwa.conf /etc/php/*/apache2/conf.d/99-cybernest-dvwa.ini
sudo mariadb -e "DROP DATABASE IF EXISTS dvwa; DROP USER IF EXISTS 'dvwa'@'localhost', 'dvwa'@'127.0.0.1';"
```

Atau pulihkan ke snapshot VM `01-Clean-Baseline`. Cadangan konfigurasi bukan rollback
otomatis.

## 9. Hasil pengujian

### Uji sandbox (Ubuntu 24.04, PHP 8.3, MariaDB 10.11, `systemctl` ditiru) — bukan MX Linux

| Uji | Hasil |
| --- | --- |
| `bash -n` dan `shellcheck` pada script | Lulus (hanya info SC1091/SC2015) |
| Instalasi penuh sampai selesai | Lulus |
| Verifikasi commit DVWA | Lulus |
| Tabel `users` dan `guestbook` terbentuk | Lulus |
| Login `admin`/`password`, security level sesuai opsi | Lulus |
| Hak akun `dvwa` hanya pada `dvwa.*` | Lulus |
| Listener 80 dan 3306 hanya `127.0.0.1` | Lulus |
| `.git` tidak terekspos (HTTP 404) | Lulus |
| Instalasi ulang (idempoten), ganti level ke medium | Lulus |
| `lab-check.sh` mode Daily dan Lab | Lulus |
| Latihan SQLi (`OR`, `ORDER BY`, `UNION`) dan Command Injection | Lulus |

Keterbatasan uji sandbox: tidak memakai systemd sungguhan dan bukan MX Linux, sehingga
perilaku `systemctl`, reboot, dan IPv6 belum teruji.

### Uji di VM MX Linux 25.3 (isi setelah pengujian)

| Uji | Hasil |
| --- | --- |
| Instalasi `install-dvwa.sh` | BELUM DIUJI |
| Layanan tetap mati setelah reboot | BELUM DIUJI |
| `lab-check.sh` Daily dan Lab | BELUM DIUJI |
| Lab berfungsi tanpa internet | BELUM DIUJI |
| Listener IPv4/IPv6 (`ss -tlnp`) | BELUM DIUJI |
| Uji dari VM lain (lihat bagian 10) | BELUM DIUJI |
| Tes dengan firewall bawaan MX | BELUM DIUJI |

## 10. Uji dari VM lain

NAT saja tidak membuktikan bind lokal. Gunakan dua VM pada **jaringan internal**
VirtualBox (Internal Network, misalnya `cybernest-lab`) tanpa port forwarding.

1. VM Lab: beri IP statis pada adaptor internal, mis. `sudo ip addr add 10.10.10.1/24 dev <iface>`, lalu `cyberlab mode lab`.
2. VM Penguji: IP `10.10.10.2/24`.
3. Dari VM Penguji: `curl -m 5 http://10.10.10.1/DVWA/login.php` dan `nc -zv -w 3 10.10.10.1 3306`.
4. **Hasil yang diharapkan: koneksi ditolak atau timeout.** Jika berhasil, lab terekspos
   dan harus diperbaiki.
5. Dari VM Lab sendiri: `curl http://127.0.0.1/DVWA/login.php` harus berhasil.

## 11. Keterbatasan dan kendala

- Belum diuji pada MX Linux, UEFI, USB fisik, dan bersama kebijakan firewall.
- Instalasi pertama membutuhkan internet (DVWA dan paket APT).
- Modul DVWA *Insecure CAPTCHA* membutuhkan kunci reCAPTCHA dan internet, tidak tersedia offline.
- Modul *AI Assistant* DVWA membutuhkan layanan AI eksternal atau lokal; tidak dikonfigurasi.
- Lokasi DVWA (`/var/www/html/DVWA`) dan integrasi dengan `cyberlab`/`setup.sh` perlu disepakati dengan integrator.

### Uji di VM MX Linux 2.3
1. Intalasi DVWA - berhasil
2. Lab-chec.sh Daily Mode - berhasil
3. Lab  Mode dan akses browser - BErhasil
4. Reboot, lab mode tetap mati - berhasil
5. Lab mode dalam mode offline - berhasil
6. Uji materi - berhasil
7. Uji firewall - berhasil
8. hak akses dan database mati - berhasil
9. Isolasi antar vm - berhasil
10. Kebersihan repo - berhasil

Bukti pengujian tertera di google docs