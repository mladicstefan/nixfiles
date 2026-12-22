{ pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.chromium.override { commandLineArgs = "--password-store=gnome-libsecret"; })
  ];
}
