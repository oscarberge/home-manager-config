{ pkgs, username, ... }:

{
  imports = [
    # Desktop session
    ./modules/batsignal
    ./modules/cursor
    ./modules/fonts
    ./modules/gtk
    ./modules/hyprlock
    ./modules/hyprtoolkit
    ./modules/niri
    ./modules/rofi
    ./modules/swayidle
    ./modules/swaync
    ./modules/swayosd
    ./modules/waybar
    ./modules/wlsunset
    ./modules/xdg

    # Shell and terminal
    ./modules/bash
    ./modules/bat
    ./modules/btop
    ./modules/ghostty
    ./modules/starship
    ./modules/tmux

    # Development tools
    ./modules/claude-code
    ./modules/direnv
    ./modules/git
    ./modules/neovim
    ./modules/opencode
    ./modules/rust
    ./modules/vscodium
  ];

  home = {
    inherit username;
    homeDirectory = "/home/${username}";
    stateVersion = "26.05";

    packages = with pkgs; [
      binutils
      bluetui
      celluloid
      decibels
      file
      kdePackages.kdenlive
      libnotify
      loupe
      nautilus
      nil
      nixfmt
      nodejs
      pavucontrol
      pnpm
      python3
      spotify
      swaybg
      wl-clipboard
    ];
  };

  programs = {
    firefox.enable = true;
    home-manager.enable = true;
    obs-studio.enable = true;
    prismlauncher.enable = true;
    uv.enable = true;
    yazi.enable = true;
  };

  services = {
    cliphist.enable = true;
    hyprpolkitagent.enable = true;
    network-manager-applet.enable = true;
  };

  # Start nm-applet with --indicator so its icon appears in Waybar's tray
  xsession.preferStatusNotifierItems = true;

  news.display = "silent";
}
