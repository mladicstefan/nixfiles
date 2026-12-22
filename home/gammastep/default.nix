{ lib, ... }:
{
  systemd.user.services.gammastep.Install.WantedBy = lib.mkForce [ ];

  services.gammastep = {
    enable = true;
    provider = "manual";
    latitude = "44.82";
    longitude = "20.46";
    temperature = {
      day = 6500;
      night = 2600;
    };
    settings.general = {
      adjustment-method = "wayland";
      brightness-day = "1.0";
      brightness-night = "0.6";
      gamma-day = "1.0:1.0:1.0";
      gamma-night = "0.8:0.7:0.6";
    };
  };
}
