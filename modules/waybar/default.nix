{ pkgs, ... }:

{
  programs.waybar = {
    enable = true;
    systemd.enable = true;
    style = ./style.css;

    settings.mainBar = {
      layer = "top";
      position = "left";
      margin-top = 0;
      margin-bottom = 0;
      margin-left = 0;
      margin-right = 0;
      spacing = 0;
      reload_style_on_change = true;

      modules-left = [
        "custom/launcher"
        "clock"
        "cpu"
      ];
      modules-center = [
        "mpris"
        "hyprland/workspaces"
        "privacy"
      ];
      modules-right = [
        "group/extras"
        "network"
        "bluetooth"
        "pulseaudio#microphone"
        "group/audio"
        "group/brightness"
        "power-profiles-daemon"
        "battery"
      ];

      "custom/launcher" = {
        format = "";
        align = 0.5;
        tooltip = false;
        on-click = "rofi -show drun";
        on-click-right = "${pkgs.ghostty}/bin/ghostty";
      };

      clock = {
        interval = 1;
        format = "{:%H\n%M}";
        format-alt = "{:%d\n%m\n%y}";
        tooltip-format = "<tt><small>{calendar}</small></tt>";
      };

      cpu = {
        format = "{icon}";
        format-icons = [
          "<span size='14pt'>⠁</span>"
          "<span size='14pt'>⠉</span>"
          "<span size='14pt'>⠙</span>"
          "<span size='14pt'>⠛</span>"
          "<span size='14pt'>⠟</span>"
          "<span size='14pt'>⠿</span>"
        ];
        interval = 1;
        tooltip = true;
        tooltip-format = "CPU Frequency: {avg_frequency} GHz";
        on-click = "${pkgs.ghostty}/bin/ghostty -e ${pkgs.btop}/bin/btop";
      };

      mpris = {
        format = "<span size='14pt'>󰐎</span>";
        interval = 1;
        on-click = "${pkgs.playerctl}/bin/playerctl play-pause";
        on-click-right = "${pkgs.playerctl}/bin/playerctl next";
        on-click-middle = "${pkgs.playerctl}/bin/playerctl previous";
        tooltip = true;
        tooltip-format = "{title}";
      };

      "hyprland/workspaces" = {
        all-outputs = true;
        format = "{icon}";
        format-icons = {
          default = "󰄰";
          active = "󰄯";
        };
      };

      privacy = {
        icon-size = 14;
        transition-duration = 250;
        modules = [
          {
            type = "screenshare";
            tooltip = false;
          }
        ];
        ignore = [
          {
            type = "screenshare";
            name = "obs";
          }
        ];
      };

      "group/extras" = {
        orientation = "inherit";
        drawer = {
          transition-duration = 400;
          children-class = "extras";
          transition-left-to-right = false;
        };
        modules = [
          "image#tray-chevron"
          "tray"
        ];
      };

      "image#tray-chevron" = {
        path = "${./tray-chevron.svg}";
        size = 22;
        tooltip = false;
      };

      tray = {
        spacing = 16;
        reverse-direction = true;
        icon-size = 16;
        show-passive-items = false;
      };

      network = {
        format-icons = {
          wifi = [
            "<span size='12pt'>󰤯</span>"
            "<span size='12pt'>󰤟</span>"
            "<span size='12pt'>󰤢</span>"
            "<span size='12pt'>󰤥</span>"
            "<span size='12pt'>󰤨</span>"
          ];
          ethernet = "<span size='12pt'>󰈀</span>";
          disabled = "<span size='12pt'>󰤭</span>";
          disconnected = "<span size='12pt'>󰤩</span>";
        };
        format-wifi = "{icon}";
        format-ethernet = "{icon}";
        format-disconnected = "{icon}";
        format-disabled = "{icon}";
        interval = 5;
        tooltip-format = "{essid}\t{gwaddr}";
        on-click = "${pkgs.util-linux}/bin/rfkill toggle wifi";
        on-click-right = "${pkgs.ghostty}/bin/ghostty -e ${pkgs.networkmanager}/bin/nmtui";
        tooltip = true;
        max-length = 20;
      };

      bluetooth = {
        interval = 5;
        format-on = "<span size='14pt'>󰂯</span>";
        format-off = "<span size='14pt'>󰂲</span>";
        format-disabled = "<span size='14pt'>󰂲</span>";
        format-connected = "<span size='14pt'>󰂱</span>";
        format-no-controller = "<span size='14pt'>󰂯</span>";
        tooltip = true;
        tooltip-format = "{device_enumerate}";
        tooltip-format-enumerate-connected = "{device_address}";
        tooltip-format-enumerate-connected-battery = "{device_address} | Battery: {device_battery_percentage}%";
        on-click = "${pkgs.util-linux}/bin/rfkill toggle bluetooth";
        on-click-right = "${pkgs.ghostty}/bin/ghostty -e ${pkgs.bluetui}/bin/bluetui";
      };

      "pulseaudio#microphone" = {
        format = "{format_source}";
        format-source = "<span size='14pt'>󰍬</span>";
        format-source-muted = "<span size='14pt'>󰍭</span>";
        on-click = "${pkgs.pulseaudio}/bin/pactl set-source-mute @DEFAULT_SOURCE@ toggle";
        on-click-right = "${pkgs.pavucontrol}/bin/pavucontrol -t 4";
        tooltip = false;
      };

      "group/audio" = {
        orientation = "inherit";
        drawer = {
          transition-duration = 400;
          children-class = "audio";
          transition-left-to-right = false;
        };
        modules = [
          "pulseaudio"
          "pulseaudio/slider"
        ];
      };

      pulseaudio = {
        interval = 1;
        format = "{icon}";
        format-icons = [
          "<span size='14pt'>󰕿</span>"
          "<span size='14pt'>󰖀</span>"
          "<span size='14pt'>󰕾</span>"
        ];
        format-muted = "<span size='14pt'>󰝟</span>";
        on-click = "${pkgs.pulseaudio}/bin/pactl set-sink-mute @DEFAULT_SINK@ toggle";
        on-click-right = "${pkgs.pavucontrol}/bin/pavucontrol -t 3";
        reverse-scrolling = true;
        tooltip = true;
        tooltip-format = "Volume: {volume}%\n{desc}";
        ignored-sinks = [ "Easy Effects Sink" ];
      };

      "pulseaudio/slider" = {
        min = 0;
        max = 100;
        orientation = "vertical";
      };

      "group/brightness" = {
        orientation = "inherit";
        drawer = {
          transition-duration = 400;
          children-class = "brightness";
          transition-left-to-right = false;
        };
        modules = [
          "backlight"
          "backlight/slider"
        ];
      };

      # Leave the device unset so Waybar detects this machine's backlight.
      backlight = {
        format = "{icon}";
        format-icons = [
          "󰃚"
          "󰃛"
          "󰃜"
          "󰃝"
          "󰃞"
          "󰃟"
          "󰃠"
        ];
        reverse-scrolling = true;
        smooth-scrolling-threshold = 0.2;
        tooltip = false;
      };

      "backlight/slider" = {
        min = 0;
        max = 100;
        orientation = "vertical";
      };

      "power-profiles-daemon" = {
        format = "{icon}";
        align = 0.5;
        tooltip-format = "Power profile: {profile}\nClick to cycle power profiles";
        format-icons = {
          default = "";
          performance = "";
          balanced = "";
          power-saver = "";
        };
      };

      battery = {
        interval = 5;
        states.critical = 10;
        format = "{icon}";
        format-icons = [
          "<span size='14pt'>󰁺</span>"
          "<span size='14pt'>󰁻</span>"
          "<span size='14pt'>󰁼</span>"
          "<span size='14pt'>󰁽</span>"
          "<span size='14pt'>󰁾</span>"
          "<span size='14pt'>󰁿</span>"
          "<span size='14pt'>󰂀</span>"
          "<span size='14pt'>󰂁</span>"
          "<span size='14pt'>󰂂</span>"
          "<span size='14pt'>󰁹</span>"
        ];
        format-charging = "<span size='14pt'>󰂄</span>";
        format-plugged = "<span size='14pt'>󰚥</span>";
        format-critical = "<span size='14pt'>󰂃</span>";
        tooltip = true;
        tooltip-format = "Charge: {capacity}%";
        tooltip-format-charging = "Charging: {capacity}%";
      };
    };
  };
}
