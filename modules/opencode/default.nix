{ ... }:

{
  programs.opencode = {
    enable = true;

    agents.professor = ./agents/professor.md;

    cli = {
      theme.name = "kanagawa";
      session.submit_scroll = "keep";
      tabs.mode = "off";
      scroll.speed = 1;
    };
  };
}
