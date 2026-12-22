{ lib, pkgs, ... }:
let
  names = [
    "claude-code"
    "discord"
    "obsidian"
    "viber"
  ];
in
{
  environment.systemPackages = map (name: pkgs.${name}) names;
  nixpkgs.config.allowUnfreePredicate =
    pkg: builtins.elem (lib.getName pkg) (names ++ [ "discord-unwrapped" ]);
}
