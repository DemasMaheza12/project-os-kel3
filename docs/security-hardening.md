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

## Additional Hardening for v1.0.1

### Issue Identified

During fresh installation of CyberNest OS v1.0,
NFS and RPC services became active again, resulting
in four warnings in the Security Check.

### Mitigation

Persistent systemd masking was applied to prevent
unintended activation of unused NFS/RPC services.

```sh
sudo systemctl mask --now \
  nfs-server.service \
  rpc-statd.service \
  rpcbind.socket \
  rpcbind.service
```

### Builder Verification

| Test | Result |
|---|---|
| Service masking | PASS |
| Reboot persistence | PASS |
| Daily Mode | 9 safe, 0 warnings, 0 failures |
| Lab Mode | 11 safe, 0 warnings, 0 failures |
| Lab integration test | ALL PASS |
| NFS/RPC services | Inactive |
| Daily listening entries | 4 |
| Wildcard listeners | None detected |

### Limitations

NFS/RPC functionality is unavailable while masked.
No packages were removed.

The exact cause of service reactivation during
installation has not been confirmed.

Fresh installation validation of ISO v1.0.1
is still pending.

