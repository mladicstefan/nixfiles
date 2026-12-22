{ lib, pkgs, ... }:
{
  security.apparmor.includes = {
    "tunables/global" = ''
      include "${pkgs.apparmor-profiles}/etc/apparmor.d/tunables/global"
    '';
    docker-default = "profile docker-default { }";
  };
  systemd.tmpfiles.rules = [
    "L+ /sbin/apparmor_parser - - - - ${lib.getExe' pkgs.apparmor-parser "apparmor_parser"}"
  ];
}
