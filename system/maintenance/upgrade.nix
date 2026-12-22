{
  system.autoUpgrade = {
    enable = true;
    operation = "boot";
    dates = "weekly";
    allowReboot = false;
    upgrade = false;
    flags = [
      "--override-input nixpkgs github:NixOS/nixpkgs/nixos-26.11"
      "--override-input home-manager github:nix-community/home-manager/release-26.11"
      "--override-input zen-browser github:0xc000022070/zen-browser-flake/beta"
    ];
  };
  systemd.services.nixos-upgrade.onFailure = [ "report-failure@%N.service" ];
}
