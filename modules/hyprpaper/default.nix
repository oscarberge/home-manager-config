{ config, ... }:

{
  services.hyprpaper = {
    enable = true;

    settings = {
      splash = false;

      wallpaper = [
        {
          monitor = "";
          path = "${config.home.homeDirectory}/pictures/elden-ring-madness.png";
          fit_mode = "cover";
        }
      ];
    };
  };
}
