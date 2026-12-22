{
  disko.devices.disk.main = {
    type = "disk";
    content = {
      type = "gpt";
      partitions.root = {
        label = "CRYPTROOT";
        size = "100%";
        content = {
          type = "luks";
          name = "cryptroot";
          settings.allowDiscards = false;
          content = {
            type = "btrfs";
            extraArgs = [
              "-L"
              "nixroot"
            ];
          };
        };
      };
    };
  };
}
