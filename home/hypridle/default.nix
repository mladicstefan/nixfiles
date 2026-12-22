{ lib, pkgs, ... }:
let
  hyprlock = lib.getExe pkgs.hyprlock;
  lock = "${lib.getExe' pkgs.systemd "loginctl"} lock-session";
  dpms =
    action: "${lib.getExe' pkgs.hyprland "hyprctl"} dispatch 'hl.dsp.dpms({ action = \"${action}\" })'";
in
{
  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "${lib.getExe' pkgs.procps "pgrep"} -x hyprlock || ${hyprlock}";
        before_sleep_cmd = lock;
        after_sleep_cmd = dpms "enable";
      };
      listener = [
        {
          timeout = 300;
          on-timeout = lock;
        }
        {
          timeout = 600;
          on-timeout = dpms "disable";
          on-resume = dpms "enable";
        }
        {
          timeout = 900;
          on-timeout = "${lib.getExe' pkgs.systemd "systemctl"} suspend";
        }
      ];
    };
  };
}
