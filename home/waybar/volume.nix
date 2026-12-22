{ lib, pkgs, ... }:
let
  pactl = lib.getExe' pkgs.pulseaudio "pactl";
in
{
  programs.waybar.settings.mainBar.pulseaudio = {
    on-click = lib.getExe' pkgs.pavucontrol "pavucontrol";
    on-scroll-up = "${pactl} set-sink-volume @DEFAULT_SINK@ +2%";
    on-scroll-down = "${pactl} set-sink-volume @DEFAULT_SINK@ -2%";
  };
}
