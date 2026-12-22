let
  base = [
    "noatime"
    "compress=zstd:1"
    "ssd"
    "discard=async"
  ];
  noSuidDev = base ++ [
    "nosuid"
    "nodev"
  ];
  noExec = noSuidDev ++ [ "noexec" ];
  subvolume = mountpoint: mountOptions: { inherit mountpoint mountOptions; };
in
{
  disko.devices.disk.main.content.partitions.root.content.content.subvolumes = {
    "@" = subvolume "/" base;
    "@home" = subvolume "/home" noSuidDev;
    "@snapshots" = subvolume "/.snapshots" base;
    "@var_log" = subvolume "/var/log" noExec;
    "@var_log_audit" = subvolume "/var/log/audit" noExec;
    "@var_cache" = subvolume "/var/cache" noExec;
    "@var_tmp" = subvolume "/var/tmp" noExec;
    "@var_lib_docker" = subvolume "/var/lib/docker" base;
    "@var_lib_containerd" = subvolume "/var/lib/containerd" base;
    "@var_lib_libvirt_images" = subvolume "/var/lib/libvirt/images" noExec;
    "@nix" = subvolume "/nix" (base ++ [ "nodev" ]);
  };

  fileSystems."/var/log".neededForBoot = true;
}
