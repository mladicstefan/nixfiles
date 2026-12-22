{
  programs.zsh.shellAliases = {
    cargo-miri = ''TMPDIR=$HOME/tmp MIRIFLAGS="-Zmiri-disable-isolation" cargo miri'';
    sourcesh = "source ~/.zshrc";
    ".." = "cd ..";
    "..." = "cd ../..";
    "...." = "cd ../../..";
    "~" = "cd ~";
    "-" = "cd -";
    conf = "cd ~/.config/";
    n = "nvim";
    h = "start-hyprland";
    vim = "nvim";
    vi = "nvim";
    gst = "git status";
    gaa = "git add .";
    gcm = "git commit -m";
    gp = "git push";
    gl = "git pull";
    gco = "git checkout";
    gb = "git branch";
    gd = "git diff";
    dus = "sudo du -sh";
    bt = "sudo systemctl start bluetooth.service";
    btstop = "sudo systemctl stop bluetooth.service";
  };
}
