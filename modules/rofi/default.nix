{ pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    plugins = [ pkgs.rofi-calc ];
    settings = {
      modes = [ "drun" ];
      show-icons = false;
    };
    theme = "theme";
  };

  xdg.dataFile."rofi/themes/theme.rasi".source = ./theme.rasi;
}
