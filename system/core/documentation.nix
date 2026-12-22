{ pkgs, ... }:
{
  documentation = {
    dev.enable = true;
    man.cache = {
      enable = true;
      generateAtRuntime = true;
    };
  };
  environment.systemPackages = [ pkgs.man-pages ];
}
