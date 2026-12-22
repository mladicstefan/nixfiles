{
  services.awww.enable = true;
  xdg.configFile."wallpapers" = {
    source = ./wallpapers;
    recursive = true;
  };
}
