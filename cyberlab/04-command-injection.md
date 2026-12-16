# 04 — Command Injection

## Konsep

Command Injection terjadi saat aplikasi meneruskan input pengguna ke perintah sistem
operasi tanpa pembatasan, sehingga pengguna dapat menambahkan perintah sendiri.

Kode rentan (disederhanakan):

```php
$cmd = shell_exec('ping -c 4 ' . $target);
```

## Latihan (Level Low)

Modul: **Command Injection**. Aplikasi menjalankan `ping` pada alamat yang kamu isi.

1. Masukkan `127.0.0.1`. Perhatikan keluaran ping.
2. Masukkan `127.0.0.1; whoami`. Tanda `;` memisahkan dua perintah. Siapa pengguna
   yang menjalankan web server?
3. Coba `127.0.0.1 && pwd` dan `127.0.0.1 | ls`. Apa perbedaan perilaku `;`, `&&`, dan `|`?

Latihan ini berjalan sebagai pengguna web server (`www-data`) di VM lokal.

## Pertanyaan refleksi

- Mengapa aplikasi ini berbahaya jika dipasang di server nyata?
- Apa yang dilakukan filter pada level Medium dan High, dan mengapa tidak cukup?

## Pertahanan

- Hindari memanggil shell. Gunakan fungsi bawaan bahasa pemrograman.
- Validasi input secara ketat (di sini: hanya format alamat IP yang sah).
- Jalankan layanan dengan hak akses minimum.

Lihat level Impossible: input dipecah dan diperiksa sebagai angka sebelum dipakai.
