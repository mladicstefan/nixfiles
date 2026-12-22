{ pkgs, ... }:
{
  security.apparmor = {
    policies.firejail-default.path = "${pkgs.firejail}/etc/apparmor.d/firejail-default";
    includes."local/firejail-default" = builtins.readFile ./firejail-default.local;
  };
}
