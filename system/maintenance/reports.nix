{ pkgs, ... }:
{
  systemd.tmpfiles.rules = [ "d /var/lib/reports 0700 root root 8w" ];

  systemd.services."report-failure@" = {
    scriptArgs = "%i";
    path = [
      pkgs.libnotify
      pkgs.util-linux
    ];
    serviceConfig.Type = "oneshot";
    script = builtins.readFile ./report-failure.sh;
  };
}
