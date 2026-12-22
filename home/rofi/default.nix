{
  programs.rofi = {
    enable = true;
    settings = {
      modes = [ "combi" ];
      combi-modes = [
        "window"
        "drun"
        "run"
      ];
    };
    theme = ./spotlight-dark.rasi;
  };
}
