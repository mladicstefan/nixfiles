{ pkgs, ... }:
{
  microvm.vms.dev.config.environment.systemPackages = [
    pkgs.git
    pkgs.gcc
  ];
}
