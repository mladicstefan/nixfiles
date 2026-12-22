{ lib, ... }:
let
  limits = {
    SPACE_LIMIT = "0.5";
    FREE_LIMIT = "0.2";
    NUMBER_CLEANUP = true;
    NUMBER_LIMIT = 50;
    TIMELINE_CREATE = true;
    TIMELINE_CLEANUP = true;
    TIMELINE_LIMIT_HOURLY = 2;
    TIMELINE_LIMIT_DAILY = 5;
    TIMELINE_LIMIT_WEEKLY = 7;
    TIMELINE_LIMIT_MONTHLY = 0;
    TIMELINE_LIMIT_YEARLY = 0;
    EMPTY_PRE_POST_CLEANUP = true;
  };
in
{
  services.snapper.configs = lib.mapAttrs (_: SUBVOLUME: limits // { inherit SUBVOLUME; }) {
    root = "/";
    home = "/home";
  };
}
