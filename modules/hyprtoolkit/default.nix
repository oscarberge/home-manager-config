{ ... }:

{
  # Theme for Hyprpolkitagent authentication dialogs. Colors are 0xAARRGGBB.
  xdg.configFile."hypr/hyprtoolkit.conf".text = ''
    background = 0xFF222222
    base = 0xFF2B2B2B
    alternate_base = 0xFF373737
    text = 0xFFF2F2F2
    bright_text = 0xFFF2F2F2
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
