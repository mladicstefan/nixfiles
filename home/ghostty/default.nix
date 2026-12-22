{ lib, pkgs, ... }:
{
  programs.ghostty = {
    enable = true;
    enableZshIntegration = false;
    settings = {
      theme = "Gruvbox Material";
      font-family = "IosevkaNerdFont";
      font-size = 14;
      command = "${lib.getExe pkgs.tmux} new-session -A -s main";
    };
  };
}
