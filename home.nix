{ pkgs, username, ... }:

{
  imports = [
    ./modules/niri
    ./modules/waybar
    ./modules/rofi
    ./modules/swayidle
    ./modules/hyprlock
    ./modules/hyprtoolkit
    ./modules/swaync
    ./modules/swayosd
    ./modules/wlsunset
    ./modules/fonts
    ./modules/cursor
    ./modules/xdg
    ./modules/gtk
    ./modules/batsignal
    ./modules/direnv
    ./modules/git
    ./modules/tmux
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
    wl-clipboard
    libnotify
    pavucontrol
    bluetui
    binutils
    swaybg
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

  news.display = "silent";

  programs.home-manager.enable = true;
}
