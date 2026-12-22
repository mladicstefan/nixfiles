{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    _7zz
    btop
    fastfetch
    imagemagick
    inotify-tools
    numbat
    tmux
    zip
  ];
}
