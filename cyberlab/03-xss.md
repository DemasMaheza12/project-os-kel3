# 03 — Cross-Site Scripting (XSS)

## Konsep

XSS terjadi saat aplikasi menampilkan input pengguna di halaman tanpa membersihkannya,
sehingga browser menjalankannya sebagai kode. Ada dua jenis yang dilatih di sini:

- **Reflected**: input langsung dipantulkan pada respons.
- **Stored**: input disimpan di database dan tampil bagi siapa pun yang membuka halaman.

## Latihan (Level Low)

**XSS (Reflected)**

1. Masukkan nama biasa, misalnya `Budi`, lalu perhatikan hasilnya.
2. Masukkan `<b>Budi</b>`. Teks menjadi tebal? Berarti HTML diproses.
3. Masukkan `<script>alert('XSS')</script>`. Apa yang terjadi?

**XSS (Stored)**

1. Di buku tamu, isi nama `Tes` dan pesan `<script>alert('Stored')</script>`.
   (Jika kolom pesan terbatas panjangnya, periksa elemen input di browser.)
2. Pindah halaman lalu kembali. Mengapa peringatan muncul lagi?
3. Reset database untuk membersihkan buku tamu.

## Pertanyaan refleksi

- Apa bedanya dampak Stored dibanding Reflected?
- Mengapa XSS dapat berbahaya bagi pengguna lain, bukan hanya bagi server?

## Pertahanan

- **Output encoding**: ubah `<` menjadi `&lt;` sebelum ditampilkan (`htmlspecialchars` pada PHP).
- Validasi input dengan daftar yang diizinkan.
- Gunakan header **Content-Security-Policy**.
- Tandai cookie sesi dengan `HttpOnly`.

Baca *View Source* pada level Impossible dan temukan fungsi pembersih outputnya.
