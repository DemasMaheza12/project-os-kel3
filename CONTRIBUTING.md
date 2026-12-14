# Contributing to CyberNest OS

Dokumen ini berisi panduan kontribusi untuk menjaga konsistensi, kualitas, dan kemudahan integrasi dalam pengembangan CyberNest OS.

## Development Environment

CyberNest OS dikembangkan menggunakan lingkungan berikut:

- MX Linux 25.3 (64-bit)
- XFCE Desktop Environment
- systemd
- Bash
- APT Package Manager
- MX Snapshot
- Git dan GitHub

Pengembangan dan pengujian disarankan dilakukan pada virtual machine untuk menghindari perubahan yang tidak diinginkan pada sistem utama.

## Contribution Workflow

1. Buat branch berdasarkan fitur atau komponen yang dikembangkan.
2. Implementasikan perubahan pada branch tersebut.
3. Lakukan pengujian terhadap komponen yang dikembangkan.
4. Dokumentasikan dependensi, konfigurasi, dan cara penggunaan.
5. Commit dan push perubahan ke repository.
6. Buat pull request untuk proses review dan integrasi.

Hindari melakukan perubahan langsung pada branch `main` tanpa koordinasi dengan tim.

## Branch Naming

Gunakan nama branch yang menggambarkan pekerjaan yang dilakukan.

Contoh:

- `feature/cyberlab`
- `feature/desktop-branding`
- `feature/security-health-check`
- `feature/learning-resources`
- `fix/service-configuration`
- `docs/user-guide`

Penamaan branch dapat disesuaikan dengan kebutuhan pengembangan.

## Repository Organization

Repository memiliki beberapa direktori utama:

| Directory | Purpose |
| --- | --- |
| `scripts/` | Custom scripts dan otomatisasi sistem |
| `configs/` | Konfigurasi sistem dan layanan |
| `assets/` | Logo, wallpaper, ikon, dan aset visual |
| `docs/` | Dokumentasi teknis dan panduan penggunaan |

Kontributor dapat membuat direktori atau subdirektori tambahan sesuai kebutuhan implementasi.

Struktur folder yang disarankan bersifat referensi, bukan ketentuan wajib. Setiap perubahan struktur perlu tetap mudah dipahami dan didokumentasikan agar dapat diintegrasikan dengan komponen lainnya.

## Development Guidelines

- Gunakan Bash untuk otomatisasi sistem apabila memungkinkan.
- Gunakan line ending LF untuk script dan konfigurasi Linux.
- Gunakan nama file dan variabel yang jelas.
- Dokumentasikan paket tambahan yang diperlukan.
- Hindari hardcoded path yang bergantung pada username atau perangkat pribadi.
- Gunakan hak akses administratif hanya ketika diperlukan.
- Hindari perubahan konfigurasi sistem yang tidak berkaitan dengan fitur.
- Koordinasikan perubahan pada `setup.sh` dan `packages.txt` dengan System Integrator.

## Testing

Setiap komponen perlu diuji sebelum diajukan untuk integrasi.

Pengujian dapat mencakup:

- Instalasi dependensi.
- Fungsi utama komponen.
- Penanganan kesalahan.
- Kompatibilitas dengan MX Linux.
- Hak akses pengguna.
- Dampak terhadap layanan dan konfigurasi sistem.
- Perilaku sistem setelah reboot.

Komponen cybersecurity lab harus diuji dalam lingkungan lokal dan terisolasi.

## Documentation

Setiap fitur yang dikembangkan perlu disertai dokumentasi yang mencakup:

- Deskripsi dan fungsi fitur.
- Dependensi yang diperlukan.
- Cara instalasi dan konfigurasi.
- Cara penggunaan.
- Lokasi file yang digunakan.
- Hak akses yang diperlukan.
- Hasil pengujian.
- Kendala atau keterbatasan yang diketahui.

Dokumentasi dapat disimpan dalam direktori fitur terkait atau direktori `docs/`.

## Commit Messages

Gunakan commit message yang singkat dan menggambarkan perubahan.

Contoh:

```text
feat: add welcome screen
fix: correct service status detection
docs: add lab usage guide
test: add service validation
refactor: improve setup script
chore: update package dependencies
```

## Security Guidelines

- Jangan menyimpan password, token, private key, atau informasi sensitif dalam repository.
- Jangan mengunggah file ISO atau virtual disk ke repository.
- Jangan mengekspos layanan cybersecurity lab ke jaringan publik.
- Gunakan sumber paket dan dependensi yang dapat dipercaya.
- Dokumentasikan sumber serta lisensi aset dan komponen pihak ketiga.
- Lakukan pengujian keamanan hanya pada lingkungan yang telah memberikan izin.

## Integration

Komponen yang telah dikembangkan dan diuji akan ditinjau sebelum diintegrasikan ke sistem Builder.

Proses integrasi mencakup pemeriksaan dependensi, konfigurasi, kompatibilitas antarkomponen, dan pengujian sistem secara keseluruhan sebelum pembuatan ISO menggunakan MX Snapshot.

---

CyberNest OS — Kelompok 3 | UAS Sistem Operasi.
