{ pkgs, ... }:
{
  microvm.vms.work.config.environment.systemPackages = [
    pkgs.git
    pkgs.go
  ];
}
