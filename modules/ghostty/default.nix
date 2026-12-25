{ ... }:

{
  programs.ghostty = {
    enable = true;
    settings = {
      theme = "Darkside";
      font-size = 11;
      window-width = 120;
      window-height = 35;
      bell-features = "no-title";
      mouse-hide-while-typing = true;

      # Start Bash at level 1 even when the desktop session exports SHLVL.
      env = "SHLVL=0";
    };
  };
}
