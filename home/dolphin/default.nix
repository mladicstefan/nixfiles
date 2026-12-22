{ pkgs, ... }:
{
  home.packages = [ pkgs.kdePackages.dolphin ];
  qt.kde.settings.dolphinrc.MainWindow.MenuBar = "Disabled";
}
