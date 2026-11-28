{ ... }:

{
  wayland.windowManager.hyprland = {
    enable = true;
    package = null;
    portalPackage = null;

    configType = "lua";

    # Use Hyprland 0.57.2's built-in session management rather than
    # Home Manager's additional startup/shutdown hooks.
    systemd.enable = false;

    extraConfig = builtins.readFile ./hyprland.lua;
  };
}
