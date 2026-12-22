{ lib, ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;
    configType = "lua";
    extraConfig = lib.concatMapStringsSep "\n" builtins.readFile [
      ./lua/monitors.lua
      ./lua/programs.lua
      ./lua/environment.lua
      ./lua/permissions.lua
      ./lua/animations.lua
      ./lua/gestures.lua
      ./lua/layer-rules.lua
      ./lua/binds/applications.lua
      ./lua/binds/workspaces.lua
      ./lua/binds/stash.lua
      ./lua/binds/controls.lua
      ./lua/window-rules.lua
      ./lua/settings.lua
    ];
  };
}
