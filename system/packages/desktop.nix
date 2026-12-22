{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    awww
    brightnessctl
    cliphist
    dunst
    gammastep
    gnome-themes-extra
    hyprpicker
    hyprpolkitagent
    hyprshot
    nwg-look
    papirus-icon-theme
    pavucontrol
    pipewire.jack
    rofi
    waybar
  ];
}
