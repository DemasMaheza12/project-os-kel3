# CyberNest OS v0.1 — Baseline Documentation

## 1. Project Identity

| Component | Information |
| --- | --- |
| OS Name | CyberNest OS |
| Version | POC v0.1 |
| Base Distribution | MX Linux 25.3 November |
| Architecture | AMD64 (x86_64) |
| Desktop Environment | XFCE |
| Init System | systemd |
| Remastering Tool | MX Snapshot |
| Virtualization Platform | VirtualBox |
| Kernel | 6.12.121+deb13-amd64 |

## 2. Baseline Objective

Provide a stable Linux foundation for daily computing and offline cybersecurity learning.

The baseline serves as the integration platform for system configurations, custom scripts, cybersecurity lab components, desktop customization, and learning resources.

## 3. Development Environment

| Resource | Builder VM | Tester VM |
| --- | --- | --- |
| RAM | 6 GB | 4 GB |
| CPU | 4 vCPU | 2 vCPU |
| Virtual Disk | 60 GB | 25 GB |
| Disk Format | VDI | VDI |
| Firmware | Legacy BIOS | Legacy BIOS |
| Network | NAT | NAT |
| Filesystem | ext4 | ext4 |

These configurations represent the development and testing environment, not the official minimum system requirements.

## 4. Baseline Packages

The following development utilities have been installed and verified on the Builder system:

- Git
- Curl
- Wget
- Rsync

Additional packages required for CyberNest OS are maintained in `packages.txt`.

Cybersecurity lab packages and configurations require further integration and runtime validation.

## 5. Remastering

The baseline ISO was generated using MX Snapshot from an installed MX Linux system.

The snapshot was created using the distribution-oriented account reset option to avoid retaining the original Builder account.

| Parameter | Result |
| --- | --- |
| ISO Filename | CyberNest-POC-v0.1-x64.iso |
| ISO Size | Approximately 2.91 GiB |
| Build Duration | 8 minutes 38 seconds |
| Checksum | SHA256 verified |
| Build Tool | MX Snapshot |

### SHA256

```text
15f3634210aa2517acf4b88fc27cc1747174d37141c9c63404d216f338265ede
```

This checksum applies specifically to the POC v0.1 ISO.

## 6. Customization Verification

A build information file was created at:

```text
/opt/cybernest/build-info.txt
```

Verification command:

```bash
cat /opt/cybernest/build-info.txt
```

Expected output:

```text
CyberNest OS - MX Snapshot POC v0.1
```

The file was successfully retained in both the live environment and the installed system.

## 7. Validation Results

| Test | Result |
| --- | --- |
| Original MX Linux ISO checksum | PASS |
| Original ISO checksum signature | PASS |
| Baseline installation | PASS |
| ISO generation | PASS |
| POC ISO checksum | PASS |
| Live boot | PASS |
| Live customization verification | PASS |
| Installation to virtual disk | PASS |
| Boot without installation media | PASS |
| Installed customization verification | PASS |
| systemd initialization | PASS |
| Network connectivity | PASS |
| Initial Builder account reset check | PASS |

The validation confirms the feasibility of the MX Snapshot remastering workflow.

It does not certify the functionality or security of the final CyberNest OS release.

## 8. Network Configuration Design

The following configuration files are maintained for future cybersecurity lab integration:

- `configs/apache2/ports.conf`
- `configs/apache2/cybernest-servername.conf`
- `configs/mariadb/99-cybernest.cnf`

The intended configuration restricts Apache and MariaDB network listeners to localhost.

Firewall activation, service management, application functionality, and network isolation require runtime testing after integration.

## 9. Limitations

- The POC does not include all planned CyberNest OS features.
- Testing has been performed on VirtualBox using Legacy BIOS.
- Physical hardware, UEFI, and Live USB compatibility have not been validated.
- Swap file functionality has been verified, but ZRAM is not currently active.
- A comprehensive security and sensitive-data audit is required before distribution.

## 10. Conclusion

The MX Linux baseline successfully demonstrates that CyberNest OS can be remastered into a bootable and installable ISO while preserving basic system customization.

The baseline provides a foundation for subsequent feature development, system integration, and release testing.
