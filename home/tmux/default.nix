{
  programs.tmux = {
    enable = true;
    prefix = "C-Space";
    keyMode = "vi";
    mouse = true;
    terminal = "tmux-256color";
    clock24 = true;
    secureSocket = false;
    extraConfig = builtins.readFile ./binds.conf;
  };
}
