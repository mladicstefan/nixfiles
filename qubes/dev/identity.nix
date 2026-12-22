{ pkgs, ... }:
{
  microvm.vms.dev.config.systemd.services.identity = {
    wantedBy = [ "multi-user.target" ];
    unitConfig.ConditionPathExists = "!/home/djamla/.ssh/id_ed25519";
    path = [
      pkgs.git
      pkgs.openssh
    ];
    serviceConfig = {
      Type = "oneshot";
      User = "djamla";
    };
    script = ''
      git config --global user.name "$USER"
      git config --global user.email "$USER@dev"
      ssh-keygen -q -t ed25519 -N "" -C "$USER@dev" -f ~/.ssh/id_ed25519
    '';
  };
}
