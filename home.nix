{ pkgs, username, ... }:

{
  imports = [
    ./modules/hyprland
    ./modules/hyprlauncher
    ./modules/hypridle
    ./modules/hyprlock
    ./modules/hyprpaper
    ./modules/hyprsunset
    ./modules/waybar
    ./modules/swaync
    ./modules/swayosd
    ./modules/fonts
    ./modules/cursor
    ./modules/xdg
    ./modules/gtk
    ./modules/batsignal
    ./modules/direnv
    ./modules/git
    ./modules/ghostty
    ./modules/bash
    ./modules/starship
    ./modules/neovim
    ./modules/claude-code
    ./modules/vscodium
    ./modules/rust
    ./modules/bat
    ./modules/btop
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    hyprshutdown
    wl-clipboard
    grim
    slurp
    libnotify
    pavucontrol
    bluetui
    binutils
    nautilus
    loupe
    celluloid
    decibels
    nil
    nixfmt
    python3
    spotify
    nodejs
    pnpm
    file
    kdePackages.kdenlive
  ];

  programs.obs-studio.enable = true;
  programs.uv.enable = true;
  programs.firefox.enable = true;
  programs.yazi.enable = true;
  programs.opencode.enable = true;
  programs.prismlauncher.enable = true;

  services.hyprpolkitagent.enable = true;
  services.network-manager-applet.enable = true;
  services.cliphist.enable = true;

  # Start nm-applet with --indicator so its icon appears in Waybar's tray
  xsession.preferStatusNotifierItems = true;

  programs.home-manager.enable = true;
}
