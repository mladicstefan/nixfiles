{ lib, ... }:
{
  security = {
    audit = {
      enable = true;
      backlogLimit = 8192;
      rules = lib.splitString "\n" (lib.trim (builtins.readFile ./audit.rules));
    };
    auditd.enable = true;
  };

  systemd.services.audit-rules-nixos = {
    after = [ "systemd-tmpfiles-setup.service" ];
    unitConfig.RequiresMountsFor = [
      "/run/wrappers"
      "/var/log"
    ];
  };
}
