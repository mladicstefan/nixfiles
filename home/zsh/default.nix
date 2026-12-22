{ config, lib, ... }:
{
  programs.zsh = {
    enable = true;
    dotDir = config.home.homeDirectory;
    autosuggestion.enable = true;
    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [ "git" ];
    };
    initContent = lib.concatMapStringsSep "\n" builtins.readFile [
      ./prompt.zsh
      ./mkcd.zsh
      ./extract.zsh
    ];
  };
}
