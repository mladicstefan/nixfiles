{
  microvm.vms.work = {
    autostart = false;
    restartIfChanged = false;
    config = {
      microvm = {
        vcpu = 2;
        mem = 1024;
        volumes = [
          {
            image = "home.img";
            mountPoint = "/home";
            size = 20480;
          }
        ];
        shares = [
          {
            tag = "store";
            source = "/nix/store";
            mountPoint = "/nix/store";
            readOnly = true;
          }
        ];
      };
      fileSystems = {
        "/home".neededForBoot = true;
        "/nix/store".options = [ "cache=loose" ];
      };
      system.stateVersion = "26.11";
    };
  };
}
