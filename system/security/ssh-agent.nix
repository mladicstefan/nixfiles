{ lib, pkgs, ... }:
{
  programs.ssh = {
    startAgent = true;
    enableAskPassword = true;
    askPassword = lib.getExe pkgs.lxqt.lxqt-openssh-askpass;
  };
}
