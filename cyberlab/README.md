# CyberLab — Materi dan Latihan Lokal

Materi belajar cybersecurity untuk pemula di CyberNest OS. Semua latihan berjalan
**offline** pada lab lokal (DVWA di `http://127.0.0.1/DVWA`) setelah sistem terpasang.

## Sebelum mulai

1. Baca [00-etika-dan-aturan.md](00-etika-dan-aturan.md). Wajib.
2. Aktifkan Lab Mode (`cyberlab mode lab`) dan buka `http://127.0.0.1/DVWA/login.php`.
3. Login `admin` / `password`, buka **DVWA Security**, pilih level **Low**.
4. Selesai berlatih, kembali ke Daily Mode (`cyberlab mode daily`).

## Daftar materi

| Berkas | Topik | Perkiraan waktu |
| --- | --- | --- |
| [00-etika-dan-aturan.md](00-etika-dan-aturan.md) | Etika, batasan hukum, aturan lab | 10 menit |
| [01-mengenal-lab.md](01-mengenal-lab.md) | Cara kerja lab, level keamanan, reset | 15 menit |
| [02-sql-injection.md](02-sql-injection.md) | SQL Injection | 30 menit |
| [03-xss.md](03-xss.md) | Cross-Site Scripting | 30 menit |
| [04-command-injection.md](04-command-injection.md) | Command Injection | 30 menit |
| [05-brute-force-login.md](05-brute-force-login.md) | Serangan tebak kata sandi dan pertahanannya | 30 menit |

## Cara belajar yang disarankan

Untuk setiap modul: pahami konsepnya, coba di level **Low**, ulangi di **Medium** dan
**High**, lalu baca kode sumber level **Impossible** untuk melihat perbaikannya
(tombol *View Source* di tiap halaman DVWA). Tujuan akhirnya adalah mampu menulis
kode yang aman, bukan sekadar menemukan celah.

## Catatan

Materi ini hanya untuk lingkungan latihan lokal yang diizinkan. DVWA sengaja dibuat
rentan; jangan pernah memasangnya di server yang dapat diakses dari internet.
DVWA dilisensikan GPL-3.0 (lihat `/var/www/html/DVWA/COPYING.txt`).
