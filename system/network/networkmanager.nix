{
  networking.networkmanager = {
    enable = true;
    dns = "systemd-resolved";
  };
  users.users.djamla.extraGroups = [ "networkmanager" ];
}
