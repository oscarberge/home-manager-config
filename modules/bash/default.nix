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
      hms = "home-manager switch --flake ~/.config/home-manager#${config.home.username}";
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-config";
      nfu = "nix flake update";
      hm-update = "( cd ~/.config/home-manager && nfu && hms && gc -m 'flake: update' -- flake.lock )";
      nixos-update = "( cd ~/nixos-config && nfu && nrs && gc -m 'flake: update' -- flake.lock )";
    };
  };
}
