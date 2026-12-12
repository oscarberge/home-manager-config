# Campfire at the Edge — Neutral Charcoal revision

This replaces the color guidance in the [previous design spec](00-previous-hyprland-design-spec.md). Its layout, typography, geometry, motion, shortcuts, notification behavior, and authentication rules still apply. Open the [before/after preview and full swatch sheet](campfire-neutral-swatch.html) in a browser.

## 1. Design direction

Make Waybar a neutral frame for the *Outer Wilds* wallpaper, not an extension of its blue sky. Change the rail from `#101A20` to `#181818`: equal red, green, and blue, with nearly the same relative luminance (0.0095 → 0.0091). The bar should feel less blue, not noticeably darker. Carry that neutrality through the panels, cards, borders, and everyday text so that a gray rail does not sit next to an otherwise blue shell.

The wallpaper still supplies the atmosphere. Keep campfire amber for focus and deliberate action, and keep cyan for live status or changing values. Neither belongs on a large resting surface. Keep the existing selection and error tints: those are local state cues, not background colors. The desktop should read as artwork first, charcoal surfaces second, and small color cues last.

## 2. Canonical palette

Values are fixed sRGB, opaque unless alpha is specified. All general-purpose neutrals are true grays; use brightness, existing outlines, and spacing to distinguish surfaces rather than tinting them.

| Token | Previous | Revised | Use |
|---|---|---|---|
| `void` | `#080D12` | `#0D0D0D` | Wallpaper fallback, deepest background |
| `rail` | `#101A20` | `#181818` | Opaque Waybar, tooltips, and tray menus |
| `panel` | `#14232C` | `#222222` | Rofi, SwayNC center and normal toasts, SwayOSD, Hyprtoolkit surfaces; basis for the lock panel |
| `card` | `#1A2C36` | `#2B2B2B` | History cards, fields, and secondary buttons |
| `hover` | `#233B47` | `#373737` | Neutral hover fill |
| `pressed` | `#304B58` | `#444444` | Neutral pressed fill |
| `line` | `#385460` | `#505050` | Decorative dividers, inactive window borders, and quiet meter tracks |
| `edge` | `#64828D` | `#909090` | Identifiable control outlines and existing floating perimeters |
| `text` | `#EDF4F1` | `#F2F2F2` | Main text and normal monochrome icons |
| `muted` | `#A9BCC2` | `#BDBDBD` | Readable secondary text, timestamps, and placeholders |
| `quiet` | `#839BA4` | `#969696` | Inactive Waybar icons and disabled controls; not normal copy |

The quiet `line` is not a sufficient control outline on dark surfaces. Use `edge` where a boundary carries meaning, not around every card or panel. It is brighter than the old blue-gray so existing control outlines remain distinct even on `pressed`.

| Token | Value (unchanged) | Use |
|---|---|---|
| `ember` | `#FFB45D` | Focus, active workspace, focused window, primary action |
| `ember-hover` | `#FFC580` | Primary action hover fill |
| `ember-pressed` | `#E49A46` | Primary action pressed fill |
| `on-ember` | `#22140A` | Text and icons on solid amber fills |
| `selection` | `#3F3023` | Selected rows and text selection; `text` normally, `ember` for Rofi's selected text |
| `signal` | `#80D3DE` | Live indicators, progress fills, privacy, charging, and checking |
| `warning` | `#F3D584` | Attention without failure, such as urgent workspaces and lock-screen Caps Lock |
| `danger` | `#FF9890` | Failure, critical urgency, or destructive text/icons |
| `danger-tint` | `#392728` | Local critical or destructive surface, with `text` for body copy |
| `success` | `#A8C98D` | Explicit success where already supported; not routine activity |

Keep existing non-color state cues: workspace glyph shapes, keyboard focus outlines, selected-row markers where already supported, and warning or error labels/icons. Do not add gradients, blur, tint to resting panels, or amber outlines to passive cards.

| Effect | CSS / Slurp hex where applicable | Use |
|---|---|---|
| `shadow` | `#00000052` | Existing 32%-opaque black shadow where supported; do not add shadows |
| `scrim` | `#0D0D0D8C` | Capture outside the selection (`void` with ~55% opacity) |
| Lock panel | `#222222EB` | `panel` at ~92% opacity; labels and password field remain opaque |
| Lock backdrop dim | `#00000033` | Existing 20%-black layer over sharp wallpaper; distinct from `scrim` |
| Capture selection fill | `#80D3DE14` | Existing `signal` at ~8% opacity |

## 3. Apply the palette, not a new layout

These mappings are implemented in the Home Manager sources. Keep future edits in those sources, not generated files. Keep each toolkit's notation: CSS and Slurp use `#RRGGBBAA`, Hyprland and Hyprlock use `rgba(RRGGBBAA)`, and Hyprtoolkit uses `0xAARRGGBB`. For example, the lock panel is `rgba(222222eb)`; the opaque toolkit `background` is `0xFF222222`.

| Component | Source and color mapping |
|---|---|
| Waybar | [`../waybar/style.css`](../waybar/style.css): `@background` → `rail`, `@foreground` → `text`, `@muted` → `quiet`, `@hover` → `hover`, `@border` → `line`, `@edge` → `edge`; leave `@accent`, `@signal`, `@warning`, and `@error` mapped to their existing semantic tokens. Also recolor the fixed `text` fill in [`../waybar/tray-chevron.svg`](../waybar/tray-chevron.svg); preserve the glyph and its animation. |
| Waybar hover | Keep the existing 50% hover opacity. On a muted or disconnected status icon that uses this rule, use `muted` instead of `quiet` **as the hover foreground before opacity** so the state glyph stays discernible. Keep idle workspace icons at `quiet`. No layout, slider geometry, or interaction changes. |
| Hyprland / region capture | [`hyprland.lua`](hyprland.lua): compositor fallback → `void`, inactive window border → `line`, active border stays `ember`. Slurp gets the new `scrim`; the 2 px `ember` outline and translucent `signal` fill stay. Hyprpaper's wallpaper, fit, and splash settings are unchanged. |
| Rofi launcher / clipboard picker | [`default.nix`](default.nix): menu → `panel`, search field → `card`, placeholder → `muted`, ordinary text → `text`. Keep the selected `selection` fill and `ember` text. |
| SwayNC | [`../swaync/style.css`](../swaync/style.css): update the neutral variables and their inherited aliases. Keep `panel` on the center and regular toasts, `card` on history/widgets and controls, `line` on decorative card borders, and `edge` on toast and control outlines. Keep DND, progress, focus, and critical mappings as in the previous spec; do not recolor app artwork. |
| SwayOSD | [`../swayosd/style.css`](../swayosd/style.css): `panel` body, `edge` outline, `text` icon/value, `muted` for off states where supported, `line` track and `signal` fill. Keep the existing labels/glyphs and placement. |
| Hyprlock | [`../hyprlock/default.nix`](../hyprlock/default.nix): `void` fallback, translucent lock panel from the effects table, `text` clock and password, `muted` date and placeholder, `card` input fill. Keep the existing `ember` / `signal` / `warning` / `danger` state outlines and independent 20% wallpaper dim. |
| Hyprtoolkit / shell dialogs | [`../hyprlauncher/default.nix`](../hyprlauncher/default.nix): `background` → `panel`, `base` → `card`, `alternate_base` → `hover`, both text fields → `text`. Keep `ember` and `signal` as the two accents. Leave app-owned colors and authentication behavior alone. |

## 4. Contrast and review

Targets: **4.5:1** for ordinary text and **3:1** for meaningful non-text state cues and control outlines. These are calculated sRGB contrast ratios for opaque token pairs unless noted; native rendering and wallpaper compositing still need an on-device check.

| Pair | Ratio |
|---|---:|
| `text` on `rail` / `card` | 15.86:1 / 12.65:1 |
| `muted` on `card` / `pressed` | 7.54:1 / 5.18:1 |
| `quiet` on `rail` | 6.00:1 |
| Waybar `text` / `muted` at 50% over `rail` | 4.81:1 / 3.31:1 |
| `edge` against `card` / `pressed` | 4.44:1 / 3.05:1 |
| `signal` fill against `line` track | 4.72:1 |
| `ember` text on `selection` / focus ring against `pressed` | 7.20:1 / 5.54:1 |
| `on-ember` on normal / pressed amber | 10.18:1 / 7.68:1 |
| `danger` on `danger-tint` | 6.79:1 |

1. **Check Waybar first.** Compare the two previews or the uninterrupted rail chips on the swatch sheet. Against the left side of the actual wallpaper, the new rail should look charcoal rather than navy without reading as a black cutout. Amber workspaces and cyan indicators should still be easy to find.
2. **Check the shared surfaces.** Compare Rofi selection, SwayNC cards and critical toasts, SwayOSD meters, and shell dialogs. Cards and input fills should have enough separation without making the stronger `edge` the dominant detail. Check the muted/disconnected Waybar hover states and keyboard focus, not just static defaults.
3. **Check transparency in place.** Review the centered Hyprlock panel and its text against both the brightest and darkest parts of the wallpaper; verify that the four password outlines remain distinct alongside the native state cues. Check the Slurp scrim and selection at a bright and a dark spot. The swatch is a color study, not an implementation screenshot.
