{ config, lib, ... }:
{
  systemd.user.services.work-agent = {
    wantedBy = [ "default.target" ];
    unitConfig.ConditionUser = "djamla";
    environment = { inherit (config.systemd.user.services.ssh-agent.environment) DISPLAY SSH_ASKPASS; };
    serviceConfig = {
      RuntimeDirectory = "work-agent";
      ExecStart = "${lib.getExe' config.programs.ssh.package "ssh-agent"} -D -a %t/work-agent/socket";
      SuccessExitStatus = 2;
    };
  };

  programs.ssh.hosts.work.ForwardAgent = "/run/user/1000/work-agent/socket";
}
