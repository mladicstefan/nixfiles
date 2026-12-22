{ lib, pkgs, ... }:
let
  names = [
    "burpsuite"
    "claude-code"
    "discord"
    "obsidian"
    "stremio-linux-shell"
    "viber"
  ];
in
{
  environment.systemPackages = map (name: pkgs.${name}) names;
  nixpkgs.config.allowUnfreePredicate =
    pkg: builtins.elem (lib.getName pkg) (names ++ [ "discord-unwrapped" ]);
}
