{ ... }:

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
          path = "screenshot";
          blur_passes = 3;
          brightness = 0.75;
        }
      ];

      input-field = [
        {
          monitor = "";
          size = "320, 60";
          position = "0, -60";
          rounding = 12;
          fade_on_empty = false;

          inner_color = "rgba(242424dd)";
          outer_color = "rgb(ffb454)";
          font_color = "rgb(e8edf3)";
          placeholder_text = "Password";
        }
      ];
    };
  };
}
