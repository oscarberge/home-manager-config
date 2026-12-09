{ config, ... }:

{
  services.hyprpaper = {
    enable = true;

    settings = {
      splash = false;

      wallpaper = [
        {
          monitor = "";
          path = "${config.home.homeDirectory}/pictures/outer-wilds.jpg";
          fit_mode = "contain";
        }
      ];
    };
  };
}
