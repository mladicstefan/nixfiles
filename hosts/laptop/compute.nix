{ pkgs, ... }:
{
  hardware = {
    cpu.intel.npu.enable = true;
    graphics.extraPackages = [ pkgs.intel-compute-runtime ];
  };
}
