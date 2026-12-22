{ lib, pkgs, ... }:
let
  brightnessctl = lib.getExe pkgs.brightnessctl;
in
{
  programs.waybar.settings.mainBar.backlight = {
    on-scroll-up = "${brightnessctl} set +5%";
    on-scroll-down = "${brightnessctl} set 5%-";
  };
}
