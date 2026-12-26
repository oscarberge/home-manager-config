{ ... }:

{
  programs.ghostty = {
    enable = true;
    settings = {
      theme = "Darkside";
      font-size = 10;
      window-decoration = "none";
      bell-features = "no-title";
      mouse-hide-while-typing = true;

      # Start Bash at level 1 even when the desktop session exports SHLVL.
      env = "SHLVL=0";
    };
  };
}
