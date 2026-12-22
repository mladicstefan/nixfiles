{
  fileSystems."/tmp" = {
    device = "tmpfs";
    fsType = "tmpfs";
    options = [
      "nosuid"
      "nodev"
      "noexec"
      "size=2G"
      "mode=1777"
    ];
  };
  boot.specialFileSystems."/dev/shm".options = [ "noexec" ];
}
