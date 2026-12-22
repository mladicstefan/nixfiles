{
  networking.firewall = {
    interfaces.virbr0 = {
      allowedTCPPorts = [ 53 ];
      allowedUDPPorts = [
        53
        67
      ];
    };
    extraForwardRules = ''
      iifname "virbr0" accept
    '';
  };

  systemd.tmpfiles.rules = [
    "L /var/lib/libvirt/qemu/networks/autostart/default.xml - - - - /var/lib/libvirt/qemu/networks/default.xml"
  ];
}
