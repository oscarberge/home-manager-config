{ pkgs, ... }:

let
  lock = "${pkgs.hyprlock}/bin/hyprlock";
  niri = "/run/current-system/sw/bin/niri";
in
{
  services.swayidle = {
    enable = true;
    extraArgs = [ ];

    events = {
      lock = lock;
      before-sleep = "${lock} --no-fade-in";
    };

    timeouts = [
      {
        timeout = 180;
        command = lock;
      }
      {
        timeout = 300;
        command = "${niri} msg action power-off-monitors";
        resumeCommand = "${niri} msg action power-on-monitors";
      }
    ];
  };
}
