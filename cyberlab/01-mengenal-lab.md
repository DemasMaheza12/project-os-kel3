# 01 — Mengenal Lab

## Komponen

| Komponen | Fungsi | Alamat |
| --- | --- | --- |
| Apache | Web server | `127.0.0.1:80` |
| PHP | Menjalankan kode aplikasi DVWA | di dalam Apache |
| MariaDB | Menyimpan data DVWA | `127.0.0.1:3306` |
| DVWA | Aplikasi web yang sengaja rentan | `http://127.0.0.1/DVWA` |

Semua hanya mendengarkan di `127.0.0.1` (loopback), sehingga tidak dapat dijangkau
dari komputer lain.

## Daily Mode dan Lab Mode

- **Daily Mode**: Apache dan MariaDB mati. Ini kondisi default setiap boot.
- **Lab Mode**: Apache dan MariaDB menyala, DVWA dapat dibuka.

Cek kondisi: `cyberlab status`. Pemeriksaan lebih rinci: `bash tests/lab-check.sh`.

## Login dan level keamanan

1. Buka `http://127.0.0.1/DVWA/login.php`, login `admin` / `password`.
2. Menu **DVWA Security** mengatur tingkat kesulitan:

| Level | Arti |
| --- | --- |
| Low | Tanpa pertahanan, cocok untuk memahami konsep |
| Medium | Pertahanan lemah yang bisa dilewati |
| High | Pertahanan lebih kuat, perlu cara berpikir lebih jeli |
| Impossible | Kode yang aman, dipakai sebagai contoh perbaikan |

## Reset database

Jika data rusak: buka **Setup / Reset DB** lalu klik **Create / Reset Database**.
Akun kembali ke `admin` / `password`.

## Membaca kode sumber

Tiap modul punya tombol **View Source**. Bandingkan kode level Low dan Impossible;
selisihnya adalah pelajaran utamanya.

## Latihan

1. Login dan ubah level ke Low.
2. Buka halaman **Instructions** dan baca daftar modul.
3. Reset database, lalu login ulang.
