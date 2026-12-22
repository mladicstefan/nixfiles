{ lib, pkgs, ... }:
let
  vpn-status = pkgs.writeShellApplication {
    name = "vpn-status";
    runtimeInputs = with pkgs; [
      mullvad
      iw
      iproute2
      coreutils
      gawk
      gnugrep
      gnused
    ];
    text = builtins.readFile ./vpn-status.sh;
  };
in
{
  programs.waybar.settings.mainBar."custom/vpn-status".exec = lib.getExe vpn-status;
}
