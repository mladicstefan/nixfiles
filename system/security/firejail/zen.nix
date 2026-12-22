{
  lib,
  pkgs,
  zen,
  ...
}:
{
  environment.systemPackages = [ zen ];
  systemd.tmpfiles.rules = [
    "d /home/djamla/Downloads 0755 djamla users -"
    "d /home/djamla/.zen 0700 djamla users -"
  ];
  programs.firejail.wrappedBinaries.zen-beta = {
    executable = lib.getExe zen;
    desktop = "${zen}/share/applications/zen-beta.desktop";
    profile = "${pkgs.firejail}/etc/firejail/zen-browser.profile";
  };
}
