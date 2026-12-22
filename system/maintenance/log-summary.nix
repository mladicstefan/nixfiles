{ config, pkgs, ... }:
{
  systemd.services.log-summary = {
    startAt = "weekly";
    onFailure = [ "report-failure@%N.service" ];
    after = [
      "nixos-upgrade.service"
      "restic-backups-home.service"
      "vulnerability-scan.service"
    ];
    path = [
      config.security.audit.package
      pkgs.jq
    ];
    serviceConfig.Type = "oneshot";
    script = builtins.readFile ./log-summary.sh;
  };
  systemd.timers.log-summary.timerConfig.Persistent = true;
}
