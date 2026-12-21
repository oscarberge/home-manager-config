{ config, ... }:

{
  services.hyprpaper = {
    enable = true;

    settings = {
      splash = false;

      wallpaper = [
        {
          monitor = "";
          path = "${config.home.homeDirectory}/pictures/sote-elden-ring.jpg";
          fit_mode = "cover";
        }
      ];
    };
  };
}
