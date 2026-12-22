# nixfiles

A NixOS 26.11 flake for one laptop and a virtual machine that tests it. The hosts `vm` and `laptop` share every module in `system/` and `home/`. Only hardware, disk and boot settings differ, and they are in `hosts/`. The flake imports every `.nix` file in those folders automatically.

## Features

- Hyprland desktop with waybar, hyprlock, hypridle, dunst and rofi, configured through Home Manager.
- LUKS2 disk encryption on Btrfs subvolumes, declared with disko.
- Secure Boot with lanzaboote, and TPM unlock that asks for a PIN.
- nftables firewall that drops inbound and forwarded traffic by default.
- AppArmor, audit rules, USBGuard and login lockout.
- Zen browser, started through firejail.
- snapper snapshots of `/` and `/home`, and a monthly Btrfs scrub.
- Docker and libvirt. Docker publishes ports on 127.0.0.1 only.
- Mullvad and Tailscale.
- gnome-keyring, unlocked at login. The flake holds no secrets.

## CIS controls

The table lists the safeguards of CIS Controls v8.1, Implementation Group 2, that the flake implements.

| Safeguard | Implemented by |
|---|---|
| 3.3 Configure data access control lists | Home directory mode 700 |
| 3.6 Encrypt data on end-user devices | LUKS2, unlocked by TPM and PIN |
| 3.11 Encrypt sensitive data at rest | LUKS2, and swap in memory only |
| 4.3 Configure automatic session locking | hypridle and hyprlock |
| 4.5 Implement and manage a firewall on end-user devices | nftables, default drop |
| 4.10 Enforce automatic device lockout | Lock for 10 minutes after 10 failed logins |
| 8.2 Collect audit logs | auditd and journald |
| 8.4 Standardize time synchronization | systemd-timesyncd |
| 8.5 Collect detailed audit logs | 25 audit rules |
| 8.10 Retain audit logs | journald keeps 90 days |
| 10.3 Disable autorun for removable media | USBGuard blocks unknown USB devices |
| 10.5 Enable anti-exploitation features | Secure Boot, AppArmor, kernel parameters, `noexec` and `nosuid` mounts |

## Limitations

- Only the `vm` host has been built and booted. The `laptop` host evaluates, and nobody has built it.
- The `vm` host allows root SSH with a test key and sets a test password. Use it for testing only.
- USBGuard trusts every device that is connected the first time it starts.
- Four AppArmor profiles enforce. The other upstream profiles match `/usr` paths, which NixOS does not use.
- Zen comes from a third-party flake that downloads one pinned release. The download fails if Zen deletes that release.
- Each machine creates its own Secure Boot keys and TPM enrolment. The TPM enrolment must be repeated after the Secure Boot keys change.
- The session lock is configured, and its test in the VM is still open.
- The keyring does not separate programs. Every program that runs as the user can read every unlocked secret.
