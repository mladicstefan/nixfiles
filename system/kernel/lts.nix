{ lib, pkgs, ... }:
{
  specialisation.lts.configuration = {
    boot.kernelPackages = lib.mkForce pkgs.linuxPackages_6_18;
  };
}
