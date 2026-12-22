{ lib, pkgs, ... }:
let
  credential.helper = [
    ""
    "!${lib.getExe pkgs.gh} auth git-credential"
  ];
in
{
  home.packages = [ pkgs.gh ];
  programs.git.settings.credential = {
    "https://github.com" = credential;
    "https://gist.github.com" = credential;
  };
}
