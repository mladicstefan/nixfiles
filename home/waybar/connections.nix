{ lib, pkgs, ... }:
let
  inTerminal = "${lib.getExe pkgs.ghostty} -e";
in
{
  programs.waybar.settings.mainBar = {
    bluetooth.on-click = "${inTerminal} ${lib.getExe' pkgs.bluetui "bluetui"}";
    network.on-click = "${inTerminal} ${lib.getExe' pkgs.networkmanager "nmtui"}";
  };
}
