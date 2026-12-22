{ config, ... }:
{
  services.dunst.enable = true;
  systemd.user.services.dunst.Install.WantedBy = [ config.wayland.systemd.target ];
}
