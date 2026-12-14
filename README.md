# CyberNest OS

> Linux Daily Driver & Offline Cybersecurity Lab

CyberNest OS adalah proyek remastering distribusi Linux berbasis MX Linux yang dirancang untuk mahasiswa dan pemula cybersecurity. Proyek ini menggabungkan kenyamanan sistem operasi untuk aktivitas sehari-hari dengan lingkungan latihan keamanan siber lokal yang dirancang agar dapat digunakan tanpa koneksi internet.

Konsep utama CyberNest OS adalah menyediakan satu sistem operasi untuk produktivitas sekaligus pembelajaran cybersecurity, tanpa perlu berpindah ke distribusi Linux lain.

## Fitur Utama

### Daily Mode

Mode default untuk aktivitas sehari-hari, seperti browsing, mengerjakan tugas, mengolah dokumen, dan multimedia. Firewall tetap aktif, sementara layanan cybersecurity lab dinonaktifkan untuk menjaga keamanan sistem.

### Lab Mode

Mode khusus untuk belajar cybersecurity dengan lingkungan latihan lokal berbasis Apache, MariaDB, PHP, dan DVWA (Damn Vulnerable Web Application).

Lab dirancang agar dapat diaktifkan atau dinonaktifkan melalui custom script dan hanya dapat diakses melalui localhost.

### Custom Desktop & Identity

Tampilan desktop XFCE dengan konsep clean modern, dilengkapi logo, wallpaper, tema, ikon, dan identitas visual CyberNest OS yang konsisten.

### System Automation

Custom script berbasis Bash untuk mengelola perpindahan mode, menjalankan atau menghentikan layanan lab, menampilkan status sistem, dan mencatat aktivitas pengelolaan layanan.

### Welcome Screen

Layar sambutan yang menampilkan identitas sistem operasi, informasi mode aktif, panduan penggunaan, serta pengingat etika dalam pembelajaran cybersecurity.

### Security Health Check

Fitur pemeriksaan dasar keamanan sistem, seperti status firewall, layanan aktif, port yang terbuka, dan informasi pembaruan sistem.

### Offline Learning Resources

Materi pembelajaran, panduan, dan tantangan cybersecurity lokal sebagai sarana latihan mandiri bagi pemula tanpa memerlukan koneksi internet.

## Daily Mode vs. Lab Mode

| Komponen | Daily Mode | Lab Mode |
| --- | --- | --- |
| Penggunaan | Produktivitas harian | Pembelajaran cybersecurity |
| Mode default saat boot | Ya | Tidak |
| Firewall | Aktif | Tetap aktif |
| Apache | Nonaktif | Aktif |
| MariaDB | Nonaktif | Aktif |
| DVWA | Tidak tersedia | Akses lokal |
| Aplikasi harian | Tersedia | Tersedia |

Sistem dirancang untuk kembali ke Daily Mode setiap kali melakukan boot, sehingga layanan lab hanya berjalan ketika dibutuhkan.

## Teknologi

| Komponen | Teknologi |
| --- | --- |
| Base distribution | MX Linux 25.3 |
| Desktop environment | XFCE |
| Remastering | MX Snapshot |
| Installer | MX Linux Installer |
| Package manager | APT |
| Scripting | Bash |
| Service management | systemd |
| Firewall | UFW |
| Cybersecurity lab | Apache, MariaDB, PHP, DVWA |
| Architecture | x86_64 (AMD64) |
| Target platform | PC/laptop, virtual machine, Live USB |

## Cara Menjalankan CyberNest OS

CyberNest OS dirancang untuk dijalankan melalui file ISO hasil remastering pada virtual machine maupun PC/laptop melalui Live USB.

### 1. Virtual Machine (Direkomendasikan)

1. Unduh file ISO CyberNest OS setelah tersedia.
2. Buka VirtualBox dan buat virtual machine baru dengan tipe Linux (Debian 64-bit).
3. Gunakan konfigurasi awal berikut:

| Resource | Rekomendasi awal |
| --- | --- |
| RAM | 4 GB |
| CPU | 2 vCPU |
| Virtual disk | 25 GB |
| Network | NAT |

4. Pasang file ISO pada virtual optical drive.
5. Jalankan virtual machine dan pilih opsi boot menggunakan systemd.
6. Gunakan Live Session untuk mencoba sistem atau jalankan installer untuk melakukan instalasi permanen.

Konfigurasi tersebut merupakan rekomendasi awal berdasarkan lingkungan pengujian, bukan spesifikasi minimum resmi.

### 2. Live USB

1. Siapkan flashdisk dengan kapasitas yang cukup untuk file ISO.
2. Buat bootable USB menggunakan Rufus atau Ventoy.
3. Restart PC/laptop dan pilih USB melalui boot menu.
4. Jalankan CyberNest OS dalam Live Session tanpa menginstalnya ke penyimpanan utama.

Cadangkan data flashdisk sebelum membuat bootable USB karena proses tersebut dapat menghapus data.

Dukungan Live USB dan perangkat fisik masih memerlukan pengujian lebih lanjut.

### 3. Menggunakan Daily Mode dan Lab Mode

CyberNest OS dirancang memulai setiap sesi boot dalam Daily Mode.

Untuk mengaktifkan Lab Mode:

```bash
cyberlab mode lab
```

Layanan cybersecurity lab akan diaktifkan dan DVWA dapat diakses melalui browser menggunakan alamat localhost yang telah dikonfigurasi.

Untuk melihat mode dan status layanan:

```bash
cyberlab status
```

Untuk kembali ke Daily Mode:

```bash
cyberlab mode daily
```

Perintah tersebut merupakan antarmuka yang dirancang untuk CyberNest OS dan ketersediaannya mengikuti implementasi pada versi ISO yang dirilis.

## Struktur Repository

```text
project-os-kel3/
├── assets/        # Logo, wallpaper, dan aset visual
├── configs/       # Konfigurasi sistem dan layanan
├── scripts/       # Custom scripts
├── docs/          # Dokumentasi proyek
├── packages.txt   # Daftar paket
├── setup.sh       # Script integrasi sistem
└── README.md      # Informasi proyek
```

Repository ini digunakan sebagai pusat pengembangan source code, konfigurasi, aset visual, dan dokumentasi CyberNest OS.

## Tim Pengembang

CyberNest OS dikembangkan oleh Kelompok 3 sebagai proyek akademik UAS Sistem Operasi.

| Anggota | Peran | Tanggung Jawab |
| --- | --- | --- |
| Anggota 1 | System Builder & Integrator | Base OS, integrasi sistem, remastering, dan distribusi ISO |
| Anggota 2 | Cybersecurity Lab Developer | Daily/Lab Mode, DVWA, konfigurasi layanan, dan script cyberlab |
| Anggota 3 | UI & Branding Developer | Identitas visual, desktop XFCE, dan welcome screen |
| Anggota 4 | Security & Quality Assurance | Security Health Check, materi pembelajaran, dan pengujian sistem |

## Tujuan Pengembangan

CyberNest OS dirancang untuk menjembatani kebutuhan produktivitas dan pembelajaran cybersecurity dalam satu distribusi Linux.

Nilai tambah utamanya adalah lingkungan lab offline yang terintegrasi dengan pengelolaan layanan sistem melalui Daily Mode dan Lab Mode, bukan sekadar penambahan tools keamanan.

Proyek ini juga menjadi sarana penerapan konsep Sistem Operasi, seperti:

- Manajemen proses dan layanan.
- Manajemen pengguna dan hak akses.
- Manajemen paket dan konfigurasi sistem.
- Otomatisasi menggunakan shell scripting.
- Keamanan sistem dan jaringan.
- Remastering dan distribusi sistem operasi.

## Keamanan dan Etika Penggunaan

CyberNest OS ditujukan untuk pembelajaran cybersecurity secara etis dan bertanggung jawab.

Lingkungan lab dirancang untuk penggunaan lokal dengan firewall tetap aktif dan layanan lab tidak diekspos ke jaringan publik.

Pengguna hanya diperbolehkan melakukan pengujian keamanan pada lingkungan lokal atau sistem yang telah memberikan izin pengujian.

CyberNest OS bukan merupakan server publik dan tidak ditujukan untuk menyerang sistem pihak lain.

## Referensi

- [MX Linux](https://mxlinux.org/)
- [Debian](https://www.debian.org/)
- [XFCE](https://www.xfce.org/)
- [Apache HTTP Server](https://httpd.apache.org/)
- [MariaDB](https://mariadb.org/)
- [PHP](https://www.php.net/)
- [DVWA](https://github.com/digininja/DVWA)

---

Proyek akademik — Kelompok 3 | UAS Sistem Operasi.
