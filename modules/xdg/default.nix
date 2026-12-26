{ config, ... }:

{
  home.preferXdgDirectories = true;

  xdg = {
    enable = true;

    # Shared by the desktop and lock screen.
    dataFile."wallpaper/current.jpg".source =
      config.lib.file.mkOutOfStoreSymlink "${config.xdg.userDirs.pictures}/sote-elden-ring.jpg";

    terminal-exec = {
      enable = true;
      settings.default = [ "com.mitchellh.ghostty.desktop" ];
    };

    mimeApps = {
      enable = true;

      defaultApplications = {
        "image/*" = [ "org.gnome.Loupe.desktop" ];
        "video/*" = [ "io.github.celluloid_player.Celluloid.desktop" ];
        "audio/*" = [ "org.gnome.Decibels.desktop" ];
        "text/*" = [ "org.neovim.nvim.desktop" ];
        "text/html" = [ "firefox.desktop" ];
        "application/pdf" = [ "firefox.desktop" ];
        "application/json" = [ "org.neovim.nvim.desktop" ];
        "application/yaml" = [ "org.neovim.nvim.desktop" ];
        "application/toml" = [ "org.neovim.nvim.desktop" ];
        "application/xml" = [ "org.neovim.nvim.desktop" ];
        "inode/directory" = [ "org.gnome.Nautilus.desktop" ];
      };

      associations.added."application/pdf" = [ "firefox.desktop" ];
    };

    userDirs = {
      enable = true;
      download = "${config.home.homeDirectory}/downloads";
      documents = "${config.home.homeDirectory}/documents";
      music = "${config.home.homeDirectory}/music";
      pictures = "${config.home.homeDirectory}/pictures";
      videos = "${config.home.homeDirectory}/videos";
      desktop = null;
      templates = null;
      publicShare = null;
      projects = null;
    };
  };
}
