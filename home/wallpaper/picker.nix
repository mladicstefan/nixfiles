{ pkgs, ... }:
let
  display-thumb = pkgs.writeShellApplication {
    name = "display-thumb";
    text = builtins.readFile ./display-thumb.sh;
  };
  wallpaper = pkgs.writeShellApplication {
    name = "wallpaper";
    runtimeInputs = [
      display-thumb
      pkgs.awww
      pkgs.coreutils
      pkgs.findutils
      pkgs.imagemagick
      pkgs.wofi
    ];
    text = builtins.readFile ./wallpaper.sh;
  };
in
{
  home.packages = [ wallpaper ];
  xdg.configFile."wofi/config".text = builtins.readFile ./wofi.conf;
}
