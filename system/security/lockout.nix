{ config, lib, ... }:
let
  faillock = order: control: action: {
    inherit order control;
    modulePath = "${config.security.pam.package}/lib/security/pam_faillock.so";
    settings = {
      ${action} = true;
      deny = 10;
      unlock_time = 600;
    };
  };
in
{
  security.pam.services = lib.genAttrs [ "login" "sudo" "hyprlock" ] (
    name:
    let
      after = config.security.pam.services.${name}.rules.auth.unix.order;
    in
    {
      rules.auth = {
        unix.control = lib.mkForce "[success=1 default=ignore]";
        faillock-preauth = faillock 10000 "requisite" "preauth";
        faillock-authfail = faillock (after + 10) "[default=die]" "authfail";
        faillock-authsucc = faillock (after + 20) "sufficient" "authsucc";
      };
    }
  );
}
