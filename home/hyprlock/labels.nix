{ lib, pkgs, ... }:
let
  date = lib.getExe' pkgs.coreutils "date";
in
{
  programs.hyprlock.settings.label = [
    {
      monitor = "";
      text = ''cmd[update:1000] ${date} +"%H:%M"'';
      font_size = 92;
      font_family = "Inter Display Light";
      color = "rgba(ffffffee)";
      position = "0, -110";
      halign = "center";
      valign = "top";
    }
    {
      monitor = "";
      text = ''cmd[update:60000] ${date} +"%A, %e %B"'';
      font_size = 20;
      font_family = "Inter";
      color = "rgba(ffffffb3)";
      position = "0, -225";
      halign = "center";
      valign = "top";
    }
    {
      monitor = "";
      text = "";
      font_size = 50;
      font_family = "FiraCode Nerd Font";
      color = "rgba(ffffffcc)";
      position = "0, 130";
      halign = "center";
      valign = "center";
    }
    {
      monitor = "";
      text = "$USER";
      font_size = 20;
      font_family = "Inter Display Semibold";
      color = "rgba(ffffffee)";
      position = "0, 48";
      halign = "center";
      valign = "center";
    }
  ];
}
