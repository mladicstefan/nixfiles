{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    alsa-utils
    bluetui
    bluez
    btrfs-progs
    clinfo
    dmidecode
    hwinfo
    lshw
    tpm2-tools
  ];
}
