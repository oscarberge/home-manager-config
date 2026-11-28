{ ... }:

let
  lock = "pidof hyprlock >/dev/null || hyprlock";
in
{
  services.hypridle = {
    enable = true;

    settings = {
      general = {
        lock_cmd = lock;
        before_sleep_cmd = lock;
        inhibit_sleep = 3; # Wait until locked before sleeping.
      };

      listener = [
        {
          timeout = 300; # 5 minutes
          on-timeout = lock;
        }
        {
          timeout = 600; # 10 minutes
          on-timeout = "systemctl suspend";
        }
      ];
    };
  };
}
