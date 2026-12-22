{ config, lib, ... }:
{
  services.usbguard = {
    enable = true;
    implicitPolicyTarget = "block";
    presentDevicePolicy = "apply-policy";
    insertedDevicePolicy = "apply-policy";
    IPCAllowedUsers = [ "root" ];
  };

  systemd.services.usbguard = {
    path = [ config.services.usbguard.package ];
    preStart = lib.mkBefore (builtins.readFile ./first-policy.sh);
  };
}
