{ lib, pkgs, ... }:
{
  systemd.services = {
    microvm-login-key = {
      unitConfig.ConditionPathExists = "!/var/lib/qubes/login";
      serviceConfig = {
        Type = "oneshot";
        User = "djamla";
        StateDirectory = "qubes";
        ExecStart = "${lib.getExe' pkgs.openssh "ssh-keygen"} -q -t ed25519 -N '' -C '' -f /var/lib/qubes/login";
      };
    };
    "microvm@" = {
      requires = [ "microvm-login-key.service" ];
      after = [ "microvm-login-key.service" ];
    };
  };
}
