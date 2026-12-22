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
- KeePassXC as the keyring. It asks before it gives a password to a program. The flake holds no secrets.
- An SSH agent that asks before each use of a key.

## Add a package

Add one line with the nixpkgs name to a list in `system/packages/`. Add an unfree package to `system/packages/unfree.nix`, which also allows its license.

## CIS controls

The table lists the safeguards of CIS Controls v8.1 that the flake helps to meet. Some are only partly met. Of the 56 safeguards in Implementation Group 1, 8 are met and 9 are partly met. Of the 130 in Implementation Group 2, 13 are met and 21 are partly met. Most of the rest need a backup, written procedures or routines, which a flake cannot provide.

| Safeguard | Implemented by | Status |
|---|---|---|
| 3.3 Configure data access control lists | Home directory mode 700 | partly met |
| 3.6 Encrypt data on end-user devices | LUKS2, unlocked by TPM and PIN | met |
| 3.11 Encrypt sensitive data at rest | LUKS2, and swap in memory only | met |
| 4.3 Configure automatic session locking | hypridle and hyprlock, locked through logind | met |
| 4.5 Implement and manage a firewall on end-user devices | nftables, default drop | met |
| 4.6 Securely manage enterprise assets and software | Configuration as code in git, no SSH server on the `laptop` host | met |
| 4.7 Manage default accounts | Root is locked, system accounts have no passwords | met |
| 4.10 Enforce automatic device lockout | Lock for 10 minutes after 10 failed logins | met |
| 5.3 Disable dormant accounts | One login account, all others locked | met |
| 8.2 Collect audit logs | auditd and journald | met |
| 8.4 Standardize time synchronization | systemd-timesyncd | met |
| 8.5 Collect detailed audit logs | 25 audit rules, without network addresses | partly met |
| 8.10 Retain audit logs | journald keeps at least 90 days if the 2 GB limit is not reached | met |
| 10.3 Disable autorun for removable media | No automounter is installed. USBGuard also blocks unknown USB devices | met |
| 10.5 Enable anti-exploitation features | Secure Boot, four AppArmor profiles, memory parameters, `noexec` on `/tmp`, `/var/tmp`, `/var/log` and `/dev/shm` | partly met |

## Limitations

- Only the `vm` host has been built and booted. The `laptop` host evaluates, and nobody has built it.
- The `vm` host allows root SSH with a test key and sets a test password. Use it for testing only.
- USBGuard trusts every device that is connected the first time it starts.
- Four AppArmor profiles enforce. The other upstream profiles match `/usr` paths, which NixOS does not use.
- Zen comes from a third-party flake that downloads one pinned release. The download fails if Zen deletes that release.
- Each machine creates its own Secure Boot keys and TPM enrolment. The TPM enrolment must be repeated after the Secure Boot keys change.
- KeePassXC asks before it releases a password, and that prompt is the only protection between programs of the same user. Titles, usernames and notes of exposed entries are readable without a prompt.
- The user is in the `docker` and `libvirtd` groups. Each of them gives root access without a password.
