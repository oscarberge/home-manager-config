{ config, pkgs, ... }:

let
  at =
    position: widget:
    widget
    // {
      inherit position;
      monitor = "";
      halign = "center";
      valign = "center";
    };
in
{
  programs.hyprlock = {
    enable = true;

    settings = {
      general = {
        hide_cursor = true;
        ignore_empty_input = true;
      };

      background = [
        {
          monitor = ""; # All monitors
          path = "${config.home.homeDirectory}/pictures/sote-elden-ring.jpg";
          color = "rgb(0d0d0d)";
          blur_passes = 0;
        }
      ];

      shape = [
        (at "0, 0" {
          # Native brightness only affects blurred images. Dim the sharp wallpaper instead.
          size = "100%, 100%";
          color = "rgba(00000033)";
          rounding = 0;
          border_size = 0;
          zindex = 0;
        })
        (at "0, 0" {
          size = "640, 384";
          color = "rgba(222222eb)";
          border_size = 0;
          rounding = 16;
          zindex = 1;
        })
      ];

      label = [
        (at "0, 100" {
          text = "$TIME";
          font_family = "Inter SemiBold";
          font_size = 80;
          color = "rgb(f2f2f2)";
          zindex = 2;
        })
        (at "0, 8" {
          text = ''cmd[update:60000] ${pkgs.coreutils}/bin/date '+%A, %x' | ${pkgs.gnused}/bin/sed 's/\&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g' '';
          font_family = "Inter";
          font_size = 24;
          color = "rgb(bdbdbd)";
          zindex = 2;
        })
      ];

      input-field = [
        (at "0, -104" {
          size = "512, 76";
          rounding = 12;
          outline_thickness = 3;
          fade_on_empty = false;
          zindex = 2;

          inner_color = "rgb(2b2b2b)";
          outer_color = "rgb(ffb45d)";
          check_color = "rgb(80d3de)";
          capslock_color = "rgb(f3d584)";
          fail_color = "rgb(ff9890)";
          font_color = "rgb(f2f2f2)";
          font_family = "Inter";
          placeholder_text = ''<span foreground="##BDBDBD">Password</span>'';

          dots_center = true;
          dots_rounding = -1;
          dots_size = 0.22;
          dots_spacing = 0.25;
        })
      ];
    };
  };
}
