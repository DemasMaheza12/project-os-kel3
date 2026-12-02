# project-os-kel3
# CyberNest OS

> Linux Daily Driver & Offline Cybersecurity Lab

CyberNest OS adalah proyek remastering distribusi Linux berbasis Xubuntu yang dirancang untuk mahasiswa dan pemula cybersecurity. Proyek ini menggabungkan kenyamanan sistem operasi untuk aktivitas sehari-hari dengan lingkungan latihan keamanan siber lokal yang dapat digunakan tanpa koneksi internet.

Konsep utama CyberNest OS adalah menyediakan satu sistem operasi untuk produktivitas sekaligus pembelajaran cybersecurity, tanpa perlu berpindah ke distribusi Linux lain.

## Fitur Utama

### Daily Mode

Mode default untuk aktivitas sehari-hari, seperti browsing, mengerjakan tugas, dan mengolah dokumen. Firewall tetap aktif, sementara layanan cybersecurity lab dinonaktifkan.

### Lab Mode

Mode khusus untuk belajar cybersecurity dengan lingkungan latihan lokal berbasis Apache, MariaDB, PHP, dan DVWA (Damn Vulnerable Web Application). Lab dapat diaktifkan atau dinonaktifkan melalui custom script dan dirancang agar hanya dapat diakses melalui localhost.

### Custom Desktop & Identity

Tampilan desktop XFCE dengan konsep clean modern, dilengkapi logo, wallpaper, tema, ikon, dan identitas visual yang konsisten.

### System Automation

Custom script berbasis Bash untuk mengelola perpindahan mode, menjalankan atau menghentikan layanan lab, menampilkan status sistem, dan mencatat aktivitas.

### Welcome Screen & Security Health Check

Layar sambutan yang menampilkan informasi OS, mode aktif, dan pengingat etika penggunaan lab, serta fitur pemeriksaan dasar kondisi keamanan sistem sebagai pelengkap.

### Offline Learning Resources

Materi pembelajaran, panduan, dan tantangan cybersecurity lokal sebagai sarana latihan mandiri bagi pemula.

## Daily Mode vs. Lab Mode

| Komponen | Daily Mode | Lab Mode |
| --- | --- | --- |
| Penggunaan | Produktivitas harian | Pembelajaran cybersecurity |
| Mode default saat boot | Ya | Tidak |
| Firewall | Aktif | Tetap aktif |
| Layanan lab | Nonaktif | Aktif |
| DVWA | Tidak tersedia | Akses lokal |
| Aplikasi harian | Tersedia | Tersedia |

## Teknologi

| Komponen | Teknologi |
| --- | --- |
| Base distribution | Xubuntu LTS |
| Desktop environment | XFCE |
| Remastering | Cubic |
| Scripting | Bash |
| Service management | systemd |
| Cybersecurity lab | Apache, MariaDB, PHP, DVWA |
| Arsitektur | x86_64 (AMD64) |
| Target platform | PC/laptop, virtual machine, live USB |

## Cara Menjalankan CyberNest OS

CyberNest OS dirancang untuk dijalankan melalui file ISO hasil remastering pada virtual machine maupun PC/laptop melalui Live USB. Panduan berikut merupakan rancangan penggunaan setelah ISO dan fitur utama tersedia.

### 1. Virtual Machine (Direkomendasikan)

1. Unduh file ISO CyberNest OS setelah tersedia.
2. Buka VirtualBox atau VMware dan buat virtual machine baru dengan tipe Linux (Ubuntu 64-bit).
3. Alokasikan RAM sekitar 4 GB dan 2 virtual CPU sebagai konfigurasi awal yang disarankan. Jika ingin menginstal OS, siapkan juga virtual disk sekitar 25 GB atau lebih.
4. Pasang file ISO pada virtual optical drive, lalu jalankan virtual machine.
5. Pilih opsi mencoba sistem tanpa instalasi (live session) jika tersedia, atau instal pada virtual disk untuk penggunaan berkelanjutan.

### 2. Live USB

1. Siapkan flashdisk dengan kapasitas yang cukup untuk file ISO.
2. Buat bootable USB menggunakan Rufus atau Ventoy. Cadangkan data flashdisk terlebih dahulu karena proses persiapan dapat menghapus data.
3. Restart PC/laptop dan pilih USB melalui boot menu.
4. Jalankan CyberNest OS dalam live session tanpa menginstalnya ke penyimpanan utama.

### 3. Menggunakan Daily Mode dan Lab Mode

CyberNest OS dirancang memulai setiap sesi boot dalam **Daily Mode**. Pengguna dapat menggunakan aplikasi harian tanpa mengaktifkan layanan lab.

Untuk mengaktifkan Lab Mode, buka terminal dan jalankan perintah yang direncanakan berikut:

```bash
cyberlab mode lab
```

Layanan lab akan diaktifkan dan DVWA dapat diakses melalui browser pada alamat localhost yang ditentukan oleh konfigurasi OS. Koneksi internet tidak diperlukan untuk latihan yang telah disediakan secara lokal.

Untuk melihat mode dan status layanan:

```bash
cyberlab status
```

Untuk kembali ke Daily Mode dan menghentikan layanan lab:

```bash
cyberlab mode daily
```

> Firewall dirancang tetap aktif pada kedua mode. Lab hanya untuk penggunaan lokal dan tidak boleh diekspos ke jaringan publik. Perintah di atas adalah antarmuka yang direncanakan; ketersediaan ISO, detail alamat lab, kebutuhan hak akses, dan spesifikasi minimum akan mengikuti hasil implementasi serta pengujian.

## Tujuan Pengembangan

CyberNest OS dirancang untuk menjembatani kebutuhan produktivitas dan pembelajaran cybersecurity dalam satu distribusi Linux. Nilai tambah utamanya adalah lingkungan lab offline yang terintegrasi dengan pengelolaan layanan sistem melalui Daily Mode dan Lab Mode, bukan sekadar penambahan tools keamanan.

Proyek ini juga menjadi sarana penerapan konsep Sistem Operasi, seperti manajemen proses dan layanan, hak akses, konfigurasi sistem, serta otomatisasi.

> Lingkungan lab ditujukan untuk pembelajaran etis dan pengujian berizin pada sistem lokal yang terisolasi, bukan untuk menyerang sistem pihak lain atau digunakan sebagai server publik.

---

Proyek akademik — UAS Sistem Operasi.
