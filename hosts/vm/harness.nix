{
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "prohibit-password";
    };
  };

  users.users = {
    root.openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAcBp1W79dBKmhmDZy+/q60mD23L3yBpi0TjBUDWwh98 nixos-port-vm"
    ];
    djamla.initialPassword = "vm";
  };
}
