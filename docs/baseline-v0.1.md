# CyberNest OS v0.1 — Baseline Documentation

## 1. Project Identity

- OS Name: CyberNest OS
- Version: 0.1
- Base Distribution: Xubuntu 24.04.5 LTS
- Architecture: amd64 (64-bit)
- Desktop Environment: XFCE
- Remastering Tool: Cubic
- Virtualization Platform: VirtualBox
- Build Status: Pre-build
- Responsible Role: Member 1 — Project Lead & OS Builder

## 2. Baseline Objective

Provide a Linux foundation for daily computing and
offline cybersecurity learning.

The baseline will serve as the integration platform
for components developed by other team members.

## 3. Installed Packages

| Component | Version |
|---|---|
| Apache2 | 2.4.58 |
| MariaDB | 10.11.14 |
| PHP | 8.3 |
| Curl | 8.5.0 |
| UFW | 0.36.2 |

PHP extensions:
- MySQL
- GD
- Mbstring
- XML
- Curl

The package list is maintained in packages.txt.
Versions may change during future rebuilds.

## 4. Network Configuration

### Apache2

- HTTP listener: 127.0.0.1:80
- Conditional HTTPS listener: 127.0.0.1:443
- ServerName: localhost
- Automatic startup: disabled

### MariaDB

- Bind address: 127.0.0.1
- Automatic startup: disabled

### Firewall

UFW is installed but its policy and activation
have not yet been configured or tested.

## 5. Configuration Files

- configs/apache2/ports.conf
- configs/apache2/cybernest-servername.conf
- configs/mariadb/99-cybernest.cnf

The MariaDB configuration file is intended for
future reproducible builds. The current Cubic
environment uses the existing localhost binding
in 50-server.cnf.

## 6. Static Validation Results

| Test | Result |
|---|---|
| Apache configuration syntax | PASS |
| Apache automatic startup disabled | PASS |
| MariaDB automatic startup disabled | PASS |
| Package integrity audit | PASS |
| APT dependency check | PASS |
| Apache runtime test | PENDING |
| MariaDB runtime test | PENDING |
| PHP web integration test | PENDING |
| Network isolation test | PENDING |
| ISO boot test | PENDING |

Static validation does not guarantee runtime
functionality or network isolation.

## 7. Pending Components

- DVWA installation and application database
- Daily Mode and Lab Mode automation
- Firewall configuration
- Welcome screen
- Desktop branding and visual assets
- Additional applications and security tools
- Baseline setup script
- ISO generation and testing

## 8. Collaboration Structure

- scripts/: Custom system scripts
- assets/: Branding and visual assets
- configs/: System and application configuration
- docs/: Technical documentation and test results
- packages.txt: Required package list
- setup.sh: Build automation script

## 9. Build Information

Planned ISO filename:

cybernest-os-0.1-amd64.iso

ISO generation, checksum calculation, boot testing,
and distribution are pending.

## 10. Limitations

This baseline is not the final CyberNest OS release.

Application functionality, firewall protection,
network isolation, and installation behavior
must be validated before the final release.
