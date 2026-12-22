# nixfiles

A NixOS 26.11 flake for one laptop and a virtual machine that tests it. The hosts `vm` and `laptop` share every module in `system/`, `home/` and `qubes/`. Only hardware, disk and boot settings differ, and they are in `hosts/`. The flake imports every `.nix` file in those folders automatically, a layout that import-tree also publishes [C57](CITATIONS.md?plain=1#L57).

Each numbered mark such as C7 links to the line with that number in `CITATIONS.md`, which lists every source with what was read and what it supports.

## Features

- Hyprland desktop with waybar, hyprlock, hypridle, dunst and rofi, configured through Home Manager.
- LUKS2 disk encryption on Btrfs subvolumes, declared with disko.
- Secure Boot with lanzaboote [C50](CITATIONS.md?plain=1#L50), and TPM unlock that asks for a PIN. Unlock by TPM alone has been bypassed, and a PIN prevents that attack [C49](CITATIONS.md?plain=1#L49) [C51](CITATIONS.md?plain=1#L51).
- nftables firewall that drops inbound and forwarded traffic by default.
- AppArmor, audit rules, USBGuard and login lockout.
- Kernel settings from the KSPP list [C9](CITATIONS.md?plain=1#L9) and ANSSI-BP-028 [C14](CITATIONS.md?plain=1#L14).
- Zen browser, started through firejail. firejail is a setuid program [C47](CITATIONS.md?plain=1#L47), so the flake turns off `join` and forces `nonewprivs`, the two mitigations named after its last local root hole [C48](CITATIONS.md?plain=1#L48).
- Chromium, Firefox, Burp Suite, Stremio, containerlab and Ollama. Ollama listens on 127.0.0.1 and does not start at boot.
- snapper snapshots of `/` and `/home`, and a monthly Btrfs scrub.
- Docker and libvirt. Docker publishes ports on 127.0.0.1 only.
- Mullvad and Tailscale.
- KeePassXC as the keyring [C63](CITATIONS.md?plain=1#L63). It asks before it gives a password to a program. The flake holds no secrets.
- An SSH agent that asks before each use of a key [C124](CITATIONS.md?plain=1#L124).

## Development virtual machines

Each folder in `qubes/` is one small NixOS virtual machine, built with microvm.nix [C86](CITATIONS.md?plain=1#L86) on QEMU and KVM. The design follows Qubes OS, which assumes that software has bugs and confines it in compartments [C69](CITATIONS.md?plain=1#L69).

- `dev` creates its own SSH key and git identity on first start and keeps them on its own volume.
- `work` holds no key. A separate agent on the host holds the key and asks before each use, as Qubes does with split SSH [C73](CITATIONS.md?plain=1#L73).
- `ssh dev` and `ssh work` connect over vsock as an unprivileged user. Each virtual machine has its own machine ID [C127](CITATIONS.md?plain=1#L127).
- Memory, CPUs, volume size, packages, network and autostart are plain values in the files of each folder.
- Guests use user-mode networking [C130](CITATIONS.md?plain=1#L130). A firewall rule keeps them away from the services of the host, and guests cannot reach each other.
- Each hypervisor process sees only its own guest. By default microvm.nix runs all guests as one user without a sandbox [C74](CITATIONS.md?plain=1#L74).

To add a virtual machine, copy `qubes/dev`, replace the name `dev`, and replace the number `10` with a free one.

Guests get no GPU. The kernel drivers do not offer virtual functions for this Intel GPU [C97](CITATIONS.md?plain=1#L97) [C99](CITATIONS.md?plain=1#L99), passing the only GPU through takes the display from the host [C103](CITATIONS.md?plain=1#L103), and the shared path carries Vulkan only and is meant for trusted guests [C104](CITATIONS.md?plain=1#L104) [C106](CITATIONS.md?plain=1#L106).

## Weekly jobs

- An update builds the newest nixpkgs, Home Manager and Zen for the next boot. It never switches the running system.
- A restic backup of the home directory keeps three weekly copies [C20](CITATIONS.md?plain=1#L20) and checks a tenth of the data each run.
- A vulnix scan compares installed versions with the public vulnerability list. It matches by name and reports false positives [C38](CITATIONS.md?plain=1#L38).
- A log summary lists failed units, failed logins and denied actions.

A failed job writes a line to `/var/lib/reports/failures.txt` and sends a desktop notification.

## Add a package

Add one line with the nixpkgs name to a list in `system/packages/`. Add an unfree package to `system/packages/unfree.nix`, which also allows its license.

## Standards

- CIS Controls v8.1 is the checklist [C1](CITATIONS.md?plain=1#L1). Implementation Group 1 is its minimum set, and Implementation Group 2 builds on it [C2](CITATIONS.md?plain=1#L2).
- ANSSI-BP-028 [C10](CITATIONS.md?plain=1#L10) and the KSPP recommended settings [C9](CITATIONS.md?plain=1#L9) are the sources for kernel settings.
- NIST SP 800-53 is the origin of the backup, update and scan jobs, in controls CP-9 [C6](CITATIONS.md?plain=1#L6), SI-2 [C7](CITATIONS.md?plain=1#L7) and RA-5 [C8](CITATIONS.md?plain=1#L8).
- NIST SP 800-63B sets no composition rules for passwords and allows password managers [C5](CITATIONS.md?plain=1#L5).
- NIST SP 800-125 describes the limits of virtual machines on a general-purpose host [C65](CITATIONS.md?plain=1#L65).
- NixOS has no official hardened baseline. Its hardened profile was removed [C12](CITATIONS.md?plain=1#L12).

## CIS controls

The table lists the safeguards of CIS Controls v8.1 [C1](CITATIONS.md?plain=1#L1) that the flake helps to meet. Of the 56 safeguards in Implementation Group 1, 9 are met and 12 are partly met. Of the 130 in Implementation Group 2, 14 are met and 27 are partly met. Most of the rest need written procedures or routines, which a flake cannot provide.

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
| 7.3 Perform automated operating system patch management | Weekly update | met |
| 7.4 Perform automated application patch management | Weekly update. Flatpak applications are not covered | partly met |
| 7.5 Perform automated vulnerability scans | Weekly vulnix scan, with false positives | partly met |
| 8.2 Collect audit logs | auditd and journald | met |
| 8.4 Standardize time synchronization | systemd-timesyncd | met |
| 8.5 Collect detailed audit logs | 31 audit rules, without network addresses | partly met |
| 8.10 Retain audit logs | journald keeps at least 90 days if the 2 GB limit is not reached | met |
| 8.11 Conduct audit log reviews | Weekly summary. Somebody has to read it | partly met |
| 10.3 Disable autorun for removable media | No automounter is installed. USBGuard also blocks unknown USB devices | met |
| 10.5 Enable anti-exploitation features | Secure Boot, four AppArmor profiles, kernel settings, `noexec` on `/tmp`, `/var/tmp`, `/var/log` and `/dev/shm` | partly met |
| 11.2 Perform automated backups | Weekly restic backup, on the same disk | partly met |
| 11.3 Protect recovery data | restic encrypts. The password is on the same disk | partly met |
| 11.5 Test data recovery | One restore was tested. No schedule | partly met |

## Accepted exceptions

- 5.4 asks for a separate administrator account. The one user stays in `wheel`.
- 6.5 asks for a second factor for administrator access. There is no hardware key.
- 10.1 and 10.2 ask for anti-malware software. None is installed.
- 4.8 asks to disable unused services. LLMNR and mDNS stay on.
- 11.4 asks for an isolated copy of the backup. The repository is on the internal disk until an external one is set.

## Limitations

- Only the `vm` host has been built and booted. The `laptop` host evaluates, and nobody has built it.
- The `vm` host allows root SSH with a test key and sets a test password. Use it for testing only.
- The backup is on the same disk as the data, so it does not survive a lost disk. This fails the rule of three copies with one off site [C21](CITATIONS.md?plain=1#L21).
- The weekly update on the `laptop` host builds what is in this repository on GitHub.
- USBGuard trusts every device that is connected the first time it starts, which is the upstream method for a first policy [C45](CITATIONS.md?plain=1#L45).
- Four AppArmor profiles enforce. The other upstream profiles match `/usr` paths, which NixOS does not use, and apparmor.d does not list NixOS among the systems it supports [C41](CITATIONS.md?plain=1#L41).
- Zen comes from a community flake, and Zen deletes old beta builds [C35](CITATIONS.md?plain=1#L35). The weekly update follows the newest one.
- Each machine creates its own Secure Boot keys and TPM enrolment. The TPM enrolment must be repeated after the Secure Boot keys change.
- KeePassXC asks before it releases a password, and that prompt is the only protection between programs of the same user. Titles, usernames and notes of exposed entries are readable without a prompt.
- The user is in the `docker` and `libvirtd` groups. Each of them gives root access without a password [C52](CITATIONS.md?plain=1#L52) [C54](CITATIONS.md?plain=1#L54).
- Any program of the user on the host can log in to every virtual machine. The virtual machines protect the host from their content, as on any hypervisor that runs on a general-purpose system [C65](CITATIONS.md?plain=1#L65).
- A virtual machine with a forwarded key can use it while the connection is open, as with split SSH [C73](CITATIONS.md?plain=1#L73). A key added without `ssh-add -c` is used without a prompt [C124](CITATIONS.md?plain=1#L124).
- The first connection to a virtual machine trusts its host key. Later changes are refused.
- Guests can reach the local network.
- Mullvad lockdown mode [C22](CITATIONS.md?plain=1#L22) is not set by the flake. Tailscale does not support running next to another VPN without a workaround [C15](CITATIONS.md?plain=1#L15), and Mullvad's content-blocking DNS addresses are in the range that Tailscale drops [C26](CITATIONS.md?plain=1#L26).
