{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    calibre
    discord
    kdePackages.dolphin
    ghostty
    libreoffice
    mpv
    obs-studio
    obsidian
    qalculate-qt
    qbittorrent
    rnote
    signal-desktop
    sioyek
    tor-browser
    viber
  ];
}
