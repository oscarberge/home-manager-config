{ config, ... }:

{
  programs.bash = {
    enable = true;
    shellAliases = {
      ".." = "cd ..";
      "..." = "cd ../..";
      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gd = "git diff";
      gds = "git diff --staged";
      hms = "home-manager switch --flake ${config.home.homeDirectory}/.config/home-manager#${config.home.username}";
      nrs = "sudo nixos-rebuild switch --flake ${config.home.homeDirectory}/nixos-config";
    };
  };
}
