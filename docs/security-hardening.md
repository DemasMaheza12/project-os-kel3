# CyberNest OS - Security Hardening

Tanggal pengujian: 17 Desember 2026
Base OS: MX Linux 25.3 XFCE

## Konfigurasi keamanan

- UFW aktif.
- Default incoming: deny.
- Default outgoing: allow.
- Apache dan MariaDB hanya listening pada localhost.
- Daily Mode menjadi mode default setelah boot.
- Layanan jaringan yang tidak diperlukan dinonaktifkan.

## Perintah hardening

sudo systemctl disable --now smbd nmbd
sudo systemctl disable --now nfs-server
sudo systemctl stop rpc-statd.service
sudo systemctl disable --now rpcbind.socket rpcbind.service
sudo systemctl disable --now avahi-daemon.socket avahi-daemon.service
sudo systemctl mask --now avahi-daemon.service avahi-daemon.socket

## Hasil pengujian

| Pemeriksaan | Daily Mode | Lab Mode |
|---|---|---|
| Aman | 9 | 11 |
| Peringatan | 0 | 0 |
| Gagal | 0 | 0 |
| Lab Check | PASS | PASS |
| Firewall | Aktif | Aktif |
| Port wildcard | Tidak ada | Tidak ada |

Konfigurasi hardening berhasil bertahan setelah reboot.
DVWA tetap berfungsi pada Lab Mode melalui localhost.

## Keterbatasan

- Network discovery melalui Avahi dinonaktifkan.
- Layanan berbagi file Samba dan NFS dinonaktifkan.
- Pengujian dilakukan pada Builder VM.
- ISO final masih memerlukan pengujian Live dan Install.
