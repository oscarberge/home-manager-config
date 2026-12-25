{ ... }:

{
  programs.starship = {
    enable = true;
    settings = {
      battery.disabled = true;
      shlvl = {
        disabled = false;
        threshold = 2;
      };
      directory.style = "bold green";
    };
    presets = [ "nerd-font-symbols" ];
  };
}
