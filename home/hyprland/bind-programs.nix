{ pkgs, ... }:
{
  home.packages = with pkgs; [
    neovim
    brightnessctl
    playerctl
    hyprshot
    hyprpicker
    wl-clipboard
    libnotify
  ];
}
