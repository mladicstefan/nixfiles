{ pkgs, ... }:
{
  hardware = {
    cpu.intel.updateMicrocode = true;
    enableRedistributableFirmware = true;
    firmware = [ pkgs.sof-firmware ];
  };
  services.fwupd.enable = true;
}
