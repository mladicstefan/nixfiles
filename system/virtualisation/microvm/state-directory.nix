{ lib, ... }:
{
  systemd.tmpfiles.settings."10-microvm"."/var/lib/microvms" = lib.mkForce {
    v = {
      user = "microvm";
      group = "kvm";
      mode = "0700";
    };
  };
}
