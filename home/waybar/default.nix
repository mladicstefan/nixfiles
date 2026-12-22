{
  programs.waybar = {
    enable = true;
    systemd.enable = true;
    style = ./style.css;
    settings.mainBar = builtins.fromJSON (builtins.readFile ./config.json);
  };
}
