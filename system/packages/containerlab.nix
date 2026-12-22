{ lib, pkgs, ... }:
{
  security.wrappers.containerlab = {
    source = lib.getExe pkgs.containerlab;
    owner = "root";
    group = "clab_admins";
    setuid = true;
    permissions = "u+rx,g+x";
  };
  users.groups.clab_admins = { };
  users.users.djamla.extraGroups = [ "clab_admins" ];
}
