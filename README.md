<p align="center">
  <img src="assets/logo/cybernest-logo-full.png" width="280" alt="CyberNest OS Logo">
</p>

<h1 align="center">CyberNest OS — Sentinel</h1>

<p align="center">
  Linux Daily Driver & Offline Cybersecurity Lab
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-1.0.1-blue">
  <img src="https://img.shields.io/badge/base-MX%20Linux%2025.3-orange">
  <img src="https://img.shields.io/badge/desktop-XFCE-blue">
  <img src="https://img.shields.io/badge/architecture-x86__64-green">
</p>

<p align="center">
  <img src="assets/wallpapers/cybernest-wallpaper.jpg" width="100%" alt="CyberNest OS Wallpaper">
</p>
# CyberNest OS — Sentinel

> Linux Daily Driver & Offline Cybersecurity Lab

![Version](https://img.shields.io/badge/version-1.0.1-blue)
![Base](https://img.shields.io/badge/base-MX%20Linux%2025.3-orange)
![Desktop](https://img.shields.io/badge/desktop-XFCE-lightblue)
![Architecture](https://img.shields.io/badge/architecture-x86__64-green)
![Init](https://img.shields.io/badge/init-systemd-red)

## Overview

CyberNest OS adalah distribusi Linux hasil remastering MX Linux
yang dikembangkan untuk mahasiswa dan pemula cybersecurity.

CyberNest OS mengintegrasikan sistem operasi untuk produktivitas
sehari-hari dengan lingkungan pembelajaran cybersecurity lokal
melalui dua mode penggunaan: Daily Mode dan Lab Mode.

Pengguna dapat mengaktifkan lingkungan latihan cybersecurity
tanpa harus berpindah sistem operasi atau melakukan konfigurasi
web server dan database secara manual.

## Release Information

| Information | Details |
|---|---|
| Operating System | CyberNest OS |
| Version | 1.0.1 |
| Codename | Sentinel |
| Release Date | 17 December 2026 |
| Base Distribution | MX Linux 25.3 |
| Desktop Environment | XFCE |
| Architecture | x86_64 |
| Init System | systemd |
| Remastering Tool | MX Snapshot |

## Download

| File | Description | Link |
|---|---|---|
| CyberNest-OS-v1.0.1-x64.iso | Installation and Live Boot image | https://drive.google.com/file/d/1HCVxpQvuto8SnUkWR-lRJ3nxiTmX7QNO/view?usp=drive_link |
| CyberNest-OS-v1.0.1-x64.iso.sha256 | SHA256 checksum | https://drive.google.com/file/d/1AXkGpR39chKCGzl6ShER_mQ6t588WdCR/view?usp=drive_link |

Google Drive download: Coming soon.

## Key Features

## Visual Identity

CyberNest OS memiliki identitas visual yang dikembangkan
khusus untuk merepresentasikan produktivitas dan cybersecurity.

<table>
  <tr>
    <td align="center">
      <img src="assets/wallpapers/cybernest-wallpaper.jpg" width="100%">
      <b>Desktop Wallpaper</b>
    </td>
    <td align="center">
      <img src="assets/wallpapers/cybernest-login.jpg" width="100%">
      <b>Login Wallpaper</b>
    </td>
  </tr>
</table>

### Daily Mode

Mode default untuk aktivitas sehari-hari, seperti browsing,
pengolahan dokumen, multimedia, dan kegiatan akademik.

Firewall tetap aktif, sementara layanan Apache dan MariaDB
dinonaktifkan ketika lingkungan lab tidak digunakan.

### Lab Mode

Lingkungan pembelajaran cybersecurity lokal yang terintegrasi
dengan Apache, MariaDB, PHP, dan DVWA.

Layanan lab dikonfigurasi agar hanya dapat diakses melalui
localhost dan dapat diaktifkan sesuai kebutuhan.

### CyberNest Control Center

Antarmuka grafis untuk mengelola fungsi utama sistem:

- Mengaktifkan Lab Mode.
- Kembali ke Daily Mode.
- Membuka DVWA.
- Mengakses materi pembelajaran.
- Menjalankan Security Check.
- Melihat log aktivitas CyberLab.

### Custom Desktop and Branding

- Custom CyberNest logo.
- XFCE desktop customization.
- Custom desktop and login wallpapers.
- Welcome Screen dengan informasi mode aktif.
- Application launcher dan identitas visual CyberNest OS.

### Security Health Check

Pemeriksaan dasar keamanan sistem yang mencakup:

- Status UFW firewall.
- Status Apache dan MariaDB.
- Isolasi listener layanan lab.
- Pemeriksaan layanan jaringan yang tidak diperlukan.
- Deteksi wildcard listener.

### Offline Learning Resources

Materi pembelajaran lokal mengenai:

- Etika dan aturan cybersecurity.
- Pengenalan lingkungan lab.
- SQL Injection.
- Cross-Site Scripting (XSS).
- Command Injection.
- Brute-force login.

Seluruh latihan ditujukan untuk lingkungan lokal yang
terisolasi dan telah mendapat izin pengujian.

## Daily Mode vs. Lab Mode

| Component | Daily Mode | Lab Mode |
|---|---|---|
| Default boot mode | Yes | No |
| UFW firewall | Active | Active |
| Apache | Inactive | Active |
| MariaDB | Inactive | Active |
| DVWA | Unavailable | Local access |
| Daily applications | Available | Available |
| Internet required for local lab | No | No |

## System Architecture

```mermaid
flowchart TD
    A[CyberNest OS] --> B[XFCE Desktop]
    B --> C[CyberNest Control Center]
    C --> D[CyberLab CLI]
    D --> E[Daily Mode]
    D --> F[Lab Mode]
    E --> G[Lab Services Stopped]
    F --> H[Apache and MariaDB]
    H --> I[Local DVWA]
    D --> J[Activity Log]
    C --> K[Security Check]
    K --> L[Firewall and Service Validation]
```

## Technology Stack

| Component | Technology |
|---|---|
| Base OS | MX Linux 25.3 |
| Desktop | XFCE |
| Service Management | systemd |
| Package Management | APT |
| System Automation | Bash |
| GUI Automation | YAD |
| Firewall | UFW |
| Web Server | Apache |
| Database | MariaDB |
| Web Runtime | PHP |
| Cybersecurity Lab | DVWA 2.5 |
| Virtualization | VirtualBox |
| Remastering | MX Snapshot |

## Installation Guide

### Recommended Virtual Machine Configuration

CyberNest OS telah diuji menggunakan VirtualBox dengan
konfigurasi berikut:

| Resource | Configuration |
|---|---|
| RAM | 4 GB |
| CPU | 2 vCPU |
| Virtual Disk | 25 GB |
| Network | NAT |
| OS Type | Linux / Debian 64-bit |

Konfigurasi tersebut merupakan lingkungan pengujian,
bukan spesifikasi minimum resmi.

### Installation Steps

1. Download ISO CyberNest OS v1.0.1.
2. Buat virtual machine baru menggunakan VirtualBox.
3. Pasang ISO pada virtual optical drive.
4. Jalankan virtual machine.
5. Pilih opsi boot menggunakan systemd.
6. Gunakan Live Session untuk mencoba sistem.
7. Jalankan MX Installer untuk instalasi permanen.
8. Setelah instalasi selesai, reboot dan lepaskan ISO.
9. Login menggunakan akun yang dibuat saat instalasi.

## Usage Guide

### Open CyberNest Control Center

```bash
cybernest-control
```

### Check Current Mode

```bash
cyberlab status
```

### Activate Lab Mode

```bash
cyberlab mode lab
```

Setelah Lab Mode aktif, aplikasi DVWA dapat diakses melalui:

http://127.0.0.1/DVWA/login.php

### Return to Daily Mode

```bash
cyberlab mode daily
```

### Run Security Health Check

```bash
sudo secheck
```

### View CyberLab Activity Log

```bash
sudo tail -n 30 /var/log/cyberlab.log
```

## Security Hardening

CyberNest OS menerapkan konfigurasi keamanan dasar melalui:

- UFW firewall.
- Localhost-only Apache dan MariaDB.
- Penonaktifan startup otomatis layanan lab.
- Penonaktifan layanan jaringan yang tidak diperlukan.
- Persistent masking pada layanan NFS/RPC dan Avahi.
- Pengecualian data pribadi Builder saat remastering.

Pada versi 1.0.1, masking NFS/RPC diterapkan untuk
mencegah layanan tersebut aktif kembali setelah instalasi.

Dokumentasi lebih lanjut:
[Security Hardening](docs/security-hardening.md)

## Testing and Validation

| Test | Result | Environment |
|---|---|---|
| ISO build | PASS | Builder v1.0.1 |
| MD5 verification | PASS | Builder v1.0.1 |
| SHA256 verification | PASS | Builder v1.0.1 |
| SHA256 after file transfer | PASS | Windows |
| Live Boot | PASS | ISO v1.0.1 |
| Fresh Installation | PASS | ISO v1.0.1 |
| Daily Mode Security Check | 9 safe, 0 warnings, 0 failures | Fresh install v1.0.1 |
| NFS/RPC masking | 4 units masked | Fresh install v1.0.1 |
| Lab Mode Security Check | 11 safe, 0 warnings, 0 failures | Builder |
| Lab integration test | All PASS | Builder |
| DVWA functionality | PASS | Builder and v1.0 |
| Offline lab materials | PASS | Builder |

Hasil pemeriksaan keamanan menunjukkan kondisi pemeriksaan
yang diimplementasikan oleh script secheck, bukan jaminan
bahwa sistem sepenuhnya bebas dari kerentanan.

Pengujian ulang Lab Mode dan audit privasi secara terpisah
pada fresh install v1.0.1 belum didokumentasikan.

## Repository Structure

```text
project-os-kel3/
├── assets/       # Logo, wallpapers, and visual assets
├── configs/      # System and service configurations
├── scripts/      # CyberNest custom scripts
├── docs/         # Project documentation
├── tests/        # Integration testing scripts
├── packages.txt  # Package list
├── setup.sh      # Baseline integration script
└── README.md     # Project overview
```

## Development Team

CyberNest OS dikembangkan oleh Kelompok 3 sebagai proyek
Ujian Akhir Semester mata kuliah Sistem Operasi.

| Contributor | Contribution |
|---|---|
| [DemasMaheza12](https://github.com/DemasMaheza12) | System Builder, Integration, Control Center, Hardening, Remastering |
| [MRayhanMubarok01](https://github.com/MRayhanMubarok01) | DVWA Integration, Lab Configuration, Learning Materials |
| [Salsaaax](https://github.com/Salsaaax) | UI Customization, Branding, Welcome Screen |
| [candraalfian09](https://github.com/candraalfian09) | CyberLab CLI, Security Health Check |

## Known Limitations

- Pengujian utama dilakukan menggunakan VirtualBox.
- Kompatibilitas perangkat fisik dan Live USB belum diuji.
- Security Check bukan pengganti audit keamanan menyeluruh.
- Pemeriksaan pembaruan paket belum diimplementasikan
  dalam Security Check.
- Fungsi NFS/RPC tidak tersedia selama layanan di-mask.
- setup.sh hanya mencakup integrasi baseline dan belum
  mereproduksi seluruh konfigurasi ISO secara otomatis.

## Security and Ethical Usage

CyberNest OS dibuat untuk tujuan pendidikan.

Lingkungan DVWA hanya boleh digunakan pada sistem lokal
atau lingkungan yang memiliki izin pengujian.

CyberNest OS tidak dirancang sebagai public-facing server
atau untuk melakukan pengujian terhadap sistem pihak lain
tanpa izin.

## References

- [MX Linux](https://mxlinux.org/)
- [Debian](https://www.debian.org/)
- [XFCE](https://www.xfce.org/)
- [Apache](https://httpd.apache.org/)
- [MariaDB](https://mariadb.org/)
- [PHP](https://www.php.net/)
- [DVWA](https://github.com/digininja/DVWA)

---

CyberNest OS — Sentinel v1.0.1

Developed by Group 3 — Operating Systems Final Project 2026.
