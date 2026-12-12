{ pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    plugins = [ pkgs.rofi-calc ];
    settings = {
      modes = [ "drun" ];
      show-icons = false;
    };
    theme = "campfire";
  };

  xdg.dataFile."rofi/themes/campfire.rasi".text = ''
    * {
      font: "Inter 11";
      background-color: transparent;
      text-color: #F2F2F2;
      border: 0;
      margin: 0;
      padding: 0;
    }

    window {
      location: center;
      anchor: center;
      width: 440px;
      background-color: #222222;
      border-radius: 16px;
    }

    mainbox {
      children: [ inputbar, listview ];
      padding: 12px;
      spacing: 8px;
    }

    inputbar {
      children: [ entry ];
      background-color: #2B2B2B;
      border-radius: 8px;
      padding: 9px 12px;
    }

    entry {
      placeholder: "Search…";
      placeholder-color: #BDBDBD;
    }

    listview {
      lines: 6;
      fixed-height: false;
      scrollbar: false;
      spacing: 2px;
    }

    element {
      children: [ element-text ];
      border-radius: 8px;
      padding: 7px 12px;
    }

    element-text {
      text-color: inherit;
      vertical-align: 0.5;
    }

    element normal.normal, element alternate.normal {
      background-color: transparent;
      text-color: #F2F2F2;
    }

    element selected {
      background-color: #3F3023;
      text-color: #FFB45D;
    }
  '';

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
