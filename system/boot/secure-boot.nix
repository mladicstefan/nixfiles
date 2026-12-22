{ lib, pkgs, ... }:
{
  boot = {
    loader.systemd-boot.enable = lib.mkForce false;
    lanzaboote = {
      enable = true;
      pkiBundle = "/var/lib/sbctl";
      configurationLimit = 5;
    };
  };
  environment.systemPackages = [ pkgs.sbctl ];
}
