{ pkgs, ... }:

{
  services.swaync = {
    enable = true;
    style = ./style.css;

    settings = {
      "$schema" = "${pkgs.swaynotificationcenter}/etc/xdg/swaync/configSchema.json";

      positionX = "right";
      positionY = "top";
      "control-center-positionX" = "right";
      "control-center-positionY" = "top";
      "control-center-margin-top" = 16;
      "control-center-margin-bottom" = 16;
      "control-center-margin-right" = 16;
      "control-center-margin-left" = 16;
      # This is the inner request; GTK adds 16px padding on each side.
      "control-center-width" = 368;
      "control-center-height" = 568;
      "fit-to-screen" = false;
      "control-center-layer" = "overlay";

      # The visible toast starts 16px in from the transparent host's right edge.
      "notification-window-width" = 376;
      "transition-time" = 160;
      cssPriority = "user";
      "notification-inline-replies" = true;
      "hide-on-clear" = true;

      widgets = [
        "title"
        "inhibitors"
        "dnd"
        "mpris"
        "notifications"
      ];
      "widget-config" = {
        title = {
          text = "Notifications";
          "clear-all-button" = true;
          "button-text" = "Clear all";
        };
        inhibitors."button-text" = "Clear inhibitors";
        dnd.text = "Do not disturb";
        mpris = {
          autohide = true;
          "image-size" = 48;
          "show-album-art" = "when-available";
        };
        notifications.vexpand = true;
      };
    };
  };
}
