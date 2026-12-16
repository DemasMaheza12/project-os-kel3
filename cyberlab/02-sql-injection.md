# 02 — SQL Injection

## Konsep

SQL Injection terjadi saat input pengguna disambung langsung ke query SQL sehingga
input itu ditafsirkan sebagai bagian dari perintah, bukan sebagai data.

Kode rentan (disederhanakan):

```php
$query = "SELECT first_name, last_name FROM users WHERE user_id = '$id';";
```

## Latihan (Level Low)

Modul: **SQL Injection** di menu DVWA.

1. Masukkan `1` dan klik **Submit**. Perhatikan data yang muncul.
2. Masukkan `1'` (satu tanda petik). Muncul pesan galat. Ini tanda input masuk ke query.
3. Masukkan `1' OR '1'='1`. Mengapa semua pengguna tampil? Tulis query akhirnya.
4. Masukkan `1' ORDER BY 2-- -` dan naikkan angkanya hingga galat. Berapa jumlah kolom?
5. Gunakan `UNION` untuk menampilkan nama database dan versi:
   `1' UNION SELECT database(), version()-- -`

## Pertanyaan refleksi

- Mengapa tanda petik tunggal menjadi kunci serangan ini?
- Apa yang berubah pada level Medium (lihat View Source)? Mengapa masih bisa dilewati?

## Pertahanan

- **Prepared statement** (parameterized query) memisahkan perintah dan data.
- Beri akun database hak akses minimum.
- Jangan menampilkan pesan galat database ke pengguna.

Bandingkan dengan kode level **Impossible**: temukan bagian yang memakai
prepared statement.
