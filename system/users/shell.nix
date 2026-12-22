{ pkgs, ... }:
{
  programs.zsh.enable = true;
  users.users.djamla.shell = pkgs.zsh;
}
