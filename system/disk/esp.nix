{
  disko.devices.disk.main.content.partitions.ESP = {
    label = "EFI";
    size = "1G";
    type = "EF00";
    content = {
      type = "filesystem";
      format = "vfat";
      mountpoint = "/efi";
      mountOptions = [
        "fmask=0077"
        "dmask=0077"
      ];
    };
  };
}
