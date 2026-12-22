{ lib, pkgs, ... }:
let
  script =
    name:
    pkgs.writeShellApplication {
      inherit name;
      runtimeInputs = [
        pkgs.hyprland
        pkgs.jq
      ];
      text = builtins.readFile ./${name}.sh;
    };
  unminimize = script "unminimize";
in
{
  home.packages = [ unminimize ];
  programs.waybar.settings.mainBar."custom/minimized" = {
    exec = lib.getExe (script "minimized");
    on-click = lib.getExe unminimize;
    on-click-right = "${lib.getExe' pkgs.hyprland "hyprctl"} dispatch 'hl.dsp.workspace.toggle_special(\"minimized\")'";
  };
}
