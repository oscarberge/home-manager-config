{ ... }:

{
  programs.opencode = {
    enable = true;

    cli = {
      theme.name = "kanagawa";
      session.submit_scroll = "keep";
      tabs.mode = "off";
      scroll.speed = 1;
    };
  };
}
