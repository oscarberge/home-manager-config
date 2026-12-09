{ ... }:

{
  # Still used by hyprpolkitagent and hyprshutdown. Colors are 0xAARRGGBB.
  xdg.configFile."hypr/hyprtoolkit.conf".text = ''
    background = 0xFF14232C
    base = 0xFF1A2C36
    alternate_base = 0xFF233B47
    text = 0xFFEDF4F1
    bright_text = 0xFFEDF4F1
    accent = 0xFFFFB45D
    accent_secondary = 0xFF80D3DE
    rounding_large = 16
    rounding_small = 8
    font_family = Inter
    font_family_monospace = JetBrainsMono Nerd Font Propo
    font_size = 11
    small_font_size = 9
    h1_size = 17
    h2_size = 14
    h3_size = 12
  '';
}
