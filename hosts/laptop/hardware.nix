{
  nixpkgs.hostPlatform = "x86_64-linux";

  boot = {
    initrd = {
      availableKernelModules = [
        "nvme"
        "xhci_pci"
        "thunderbolt"
        "usb_storage"
        "sd_mod"
      ];
      kernelModules = [
        "i915"
        "mei_me"
        "mei_gsc_proxy"
      ];
    };
    kernelModules = [ "kvm-intel" ];
  };
}
