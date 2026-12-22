{ pkgs, ... }:
{
  virtualisation.docker = {
    enable = true;
    extraPackages = [
      pkgs.apparmor-parser
      pkgs.nftables
    ];
    daemon.settings = {
      ip = "127.0.0.1";
      firewall-backend = "nftables";
      default-network-opts.bridge."com.docker.network.bridge.host_binding_ipv4" = "127.0.0.1";
    };
  };
  users.users.djamla.extraGroups = [ "docker" ];
  networking.firewall.extraForwardRules = ''
    iifname "docker0" accept
    iifname "br-*" accept
  '';
}
