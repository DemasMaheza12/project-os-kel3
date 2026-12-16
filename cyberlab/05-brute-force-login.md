# 05 — Serangan Tebak Kata Sandi (Brute Force)

## Konsep

Brute force mencoba banyak kombinasi kata sandi sampai ada yang berhasil. Serangan
ini efektif jika kata sandi lemah dan aplikasi tidak membatasi percobaan.

## Latihan (Level Low)

Modul: **Brute Force**.

1. Coba login manual dengan `admin` dan beberapa tebakan salah. Perhatikan pesannya.
2. Login `admin` / `password`. Mengapa berhasil dengan mudah?
3. Buat daftar sepuluh kata sandi umum, lalu hitung berapa percobaan yang
   dibutuhkan sebelum yang benar muncul.
4. Pindah ke level **Medium** dan **High**. Catat perubahan perilaku aplikasi
   (jeda waktu, token anti-CSRF).

Tujuan latihan ini adalah memahami mengapa kata sandi lemah berbahaya.
Pengujian otomatis hanya boleh dilakukan pada lab lokal ini.

## Pertanyaan refleksi

- Berapa lama waktu yang dibutuhkan jika tidak ada jeda antarpercobaan?
- Mengapa jeda dan penguncian akun mengubah kelayakan serangan?

## Pertahanan

- Kata sandi panjang dan unik; gunakan password manager.
- Batasi percobaan login dan beri jeda yang meningkat.
- Aktifkan autentikasi dua faktor.
- Simpan kata sandi sebagai hash dengan algoritma yang tepat (bcrypt, argon2).
