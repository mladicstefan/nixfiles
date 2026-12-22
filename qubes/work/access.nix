{ config, ... }:
{
  microvm.vms.work.config = {
    microvm = {
      vsock = {
        cid = 11;
        ssh.enable = true;
      };
      credentialFiles."tmpfiles.login-key" = "/var/lib/qubes/login.pub";
    };
    systemd.tmpfiles.rules = [
      "f^ /etc/ssh/authorized_keys.d/djamla 0444 root root - tmpfiles.login-key"
    ];
    services.openssh = {
      hostKeys = [
        {
          path = "/home/.host/ssh_host_ed25519_key";
          type = "ed25519";
        }
      ];
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
      };
    };
    users.users.djamla = {
      isNormalUser = true;
      uid = 1000;
    };
  };

  programs.ssh.hosts.work = {
    order = 11;
    User = "djamla";
    IdentityFile = "/var/lib/qubes/login";
    IdentitiesOnly = true;
    HostKeyAlias = "work";
    StrictHostKeyChecking = "accept-new";
    ProxyCommand = "${config.systemd.package}/lib/systemd/systemd-ssh-proxy vsock/11 22";
    ProxyUseFdpass = true;
  };
}
