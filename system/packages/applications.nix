{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    calibre
    kdePackages.dolphin
    ghostty
    libreoffice
    mpv
    obs-studio
    qalculate-qt
    qbittorrent
    rnote
    signal-desktop
    sioyek
    tor-browser
  ];
}
