{ lib, pkgs, ... }:
{
  systemd.user.tmpfiles.rules = [
    "d %h/.config/keepassxc 0700 - - -"
    "C %h/.config/keepassxc/keepassxc.ini 0600 - - - ${./keepassxc.ini}"
  ];

  systemd.user.services.keepassxc = {
    Unit = {
      Description = "KeePassXC";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Service = {
      ExecStart = lib.getExe pkgs.keepassxc;
      Environment = "SSH_AUTH_SOCK=%t/ssh-agent";
      Restart = "on-failure";
    };
    Install.WantedBy = [ "graphical-session.target" ];
  };
}
