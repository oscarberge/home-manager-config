# Campfire at the Edge — Hyprland design specification

**Reference:** the active wallpaper, `~/pictures/outer-wilds.jpg`. The left half is mostly black sky and pale stars; the lower right holds blue-green trees and machinery, with a small amber fire. The interface should follow that balance: broad, quiet blue-black surfaces, legible starlight text, and small warm highlights where the eye should land.

**Scope:** Waybar **colors only** visually; redesign the appearance of Hyprland windows, the app launcher and clipboard picker, SwayNC center and toasts, SwayOSD, Hyprlock, and shell-owned dialogs/overlays. Keep the shortcuts, Waybar layout, and notification/security behavior. Rofi replaces Hyprlauncher so the launcher can omit icons, its frame, and its divider. Ghostty, general GTK/Qt app themes, and system-wide icon/cursor themes are out of scope. This file specifies the design; it does not change any settings.

## 1. Color tokens

These are fixed sRGB colors chosen to work together, not literal pixel samples or a palette to regenerate at every wallpaper change. Hex values are opaque unless an alpha channel is written explicitly.

| Token | Value | Use |
|---|---|---|
| `void` | `#080D12` | Wallpaper fallback, scrims, deepest background |
| `rail` | `#101A20` | Waybar and its tooltips; darkest regularly used surface |
| `panel` | `#14232C` | Launcher, notification center, OSD, lock panel, dialogs |
| `card` | `#1A2C36` | Notification history cards, input fill, secondary buttons |
| `hover` | `#233B47` | Neutral hover background |
| `pressed` | `#304B58` | Neutral pressed background |
| `line` | `#385460` | Decorative separators, inactive window edge, quiet meter track |
| `edge` | `#64828D` | Boundaries needed to identify a control or floating surface |
| `text` | `#EDF4F1` | Main text, normal icons, and labels |
| `muted` | `#A9BCC2` | Metadata, placeholder, timestamps, and readable secondary text |
| `quiet` | `#839BA4` | Inactive items on `rail`, or disabled controls; not normal text on hover or pressed fills |
| `ember` | `#FFB45D` | Focus ring, selected workspace, primary action, focused window |
| `ember-hover` | `#FFC580` | Primary action hover |
| `ember-pressed` | `#E49A46` | Primary action pressed |
| `on-ember` | `#22140A` | Text/icon on a solid amber fill |
| `selection` | `#3F3023` | Selected row or text-selection background, paired with `text` |
| `signal` | `#80D3DE` | Live status, slider/progress fills, privacy and charging indicators |
| `warning` | `#F3D584` | Attention without failure: urgent workspace or Caps Lock on the lock screen |
| `danger` | `#FF9890` | Critical alert, error, or destructive text/icon |
| `danger-tint` | `#392728` | Background for failure or a destructive control |
| `success` | `#A8C98D` | Explicit completion, not routine activity |
| `shadow` | `#00000052` | One soft 32%-black elevation shadow |
| `scrim` | `#080D128C` | 55%-opaque night overlay, only where the wallpaper must show through |

**Color rules.** Most of the interface should be `panel`/`card` with `text` and `muted`. Use amber for “this is where your action goes,” cyan for “this is active or changing,” yellow for warnings, and red for failures. Do not use either accent as an entire panel fill. Use an icon, label, border, or shape change in addition to color for selection and important states. No gradients, glowing borders, textured panels, or glass blur; the artwork already supplies the texture and glow.

**Contrast.** Aim for at least 4.5:1 for ordinary text and 3:1 for meaningful control outlines/fills. Checked on the opaque palette: `text` on `card` 12.91:1, `muted` on `card` 7.31:1, `quiet` on `rail` 6.04:1, `on-ember` on `ember` 10.18:1, `edge` on `card` 3.51:1, and `signal` on `line` 4.72:1. `line` is not a focus indicator or a standalone control boundary. Recheck colors that a toolkit darkens or composites.

## 2. Shared dimensions and interaction

All distances are **logical pixels**, not physical pixels. The reference session is 1280 × 800 logical pixels (`eDP-1`, 2560 × 1600 at scale 2). Keep the same logical sizes on other scales. Native units and hardcoded exceptions are called out below.

| Property | Specification |
|---|---|
| Spacing | 4 for tiny gaps; 8 for icon/text and related controls; 12 for card padding and nearby groups; 16 for panel padding and edge inset; 20 for spacious dialogs; 24 when separating sections |
| Corners | 16 outer panels/dialogs; 12 cards, toasts, and OSD; 10 window corners; 8 controls, entries, internal media, and rows; 3 for a 6-high meter; pill only for a switch track, thumb, or status dot |
| Borders | 1 `line` for decorative dividers, 1 `edge` for a floating perimeter or identifiable field, 2 `ember` for keyboard focus; keep focus within reserved border/outline space so it does not shift layout |
| Elevation | Opaque surfaces first. Use at most one shadow: `0 8px 24px #00000052` where the toolkit and surface bounds support it. Skip it rather than clipping it or adding a second compositor shadow. No shadows on child rows or controls. |
| Typography | Inter: 14/20 regular body, 14/20 semibold row title, 18/24 semibold panel title, 12/16 regular metadata. Use JetBrainsMono Nerd Font Propo at 13/18 for technical or numeric readouts where separately styleable. These are size/line-height pairs in logical px. Keep Waybar’s existing typography and allow native fallback for missing glyphs and emoji. |
| Controls/icons | 36 minimum control height, 12 horizontal padding, 8 between siblings. Icon sizes: 16 standard, 20 prominent, 32 notification artwork/OSD where noted. Keep native app icons; shell icons should be monochrome and inherit their state color. |
| Motion | 120 ms ease-out for hover/focus state changes; 160 ms ease-out for overlay entry/exit where exposed. Use a fade, not a big slide or zoom. If an app animates itself, don’t add a second compositor animation. Prefer no motion where reduced motion is wanted. |

**Control states.** A secondary button uses `card` / `edge` / `text`, then `hover` and `pressed` fills. An ordinary list row is flat until hovered; selection uses `selection` with a 2 px `ember` leading marker when available. The primary button uses `ember` / `on-ember`, then `ember-hover` and `ember-pressed`. Give danger actions `danger-tint` / `danger`; dismissal and “Clear all” are ordinary secondary actions unless the app presents them as a destructive confirmation. Focus uses a persistent outline even when the pointer is elsewhere; a primary button’s ring needs a 1 px dark separation where possible. Disabled controls use `quiet`, not wholesale opacity on a readable label. Preserve text selection, visible errors, native icons, and keyboard operation before pursuing exact geometry.

## 3. Waybar — recolor only

Keep the left-edge rail, square corners, width, typography, order, icons, hover opacity, tray and drawer behavior, spacings, slider geometry, tooltip layout, and all interactions. Do not apply the shared radius or size rules to anything drawn by Waybar.

| Existing CSS variable or use | New color |
|---|---|
| `@background` (bar and tooltips) | `rail` |
| `@foreground` (regular text/icons) | `text` |
| `@muted` (inactive workspace, disconnected or muted modules) | `quiet` |
| `@accent` on active workspace | `ember` |
| Privacy icon, charging battery, audio/brightness slider highlights | `signal` — add a color alias and remap only the existing color declarations |
| `@border` (tooltip edge and slider trough) | `line` |
| `@warning` (urgent workspace) | `warning` |
| `@error` (critical battery) | `danger` |

The existing active/idle workspace glyphs keep their distinct shapes. The regular icon color at the existing 50% hover opacity is about 4.8:1 against `rail`; do not dim it further. The stylesheet changes only color values and references. The existing launcher button invokes Rofi instead, with no change to its icon or placement.

## 4. Hyprland and Hyprpaper

- **Windows:** 10 px radius, `rounding_power = 2`, and a constant 2 px border so focus does not shift geometry. Focused border `ember`; unfocused border `line`; no gradient. Keep both focused and unfocused app content at 100% opacity.
- **Spacing:** set `gaps_in` to 4 and `gaps_out` to 10 for normal tiled workspaces. Let the compositor account for Waybar’s reserved left edge; don’t add the rail width again. Preserve current smart gaps for a lone tiled window; fullscreen stays square and borderless.
- **Depth:** no tiled-window shadow or compositor blur for this design. Use the shared shadow on shell overlays only if the component can draw it without clipping. Leave Waybar’s own animation timings alone. For compositor entry styles, prefer fade-only over pop-in scaling.
- **Window motion:** use a 250 ms cubic Bézier ease-out for window moves and layout changes, with no spring or overshoot. Keep the 160 ms opening and closing fades. Enable Hyprland’s built-in wobble at its default strength for moving and resizing floating windows only; keep tiled windows rigid and preserve the existing Steam game exclusion.
- **Wallpaper:** keep the current `contain` fit and splash disabled. Keep the negative space dark; if a surface exposes a controllable fallback behind the wallpaper, use `void`. Don’t recolor or blur the desktop image.

## 5. Rofi launcher and clipboard picker

Use the same stripped-back menu for `Super+D` and the Waybar launcher button (`rofi -show drun`), and for `Super+Shift+V` (Rofi dmenu over the existing clipboard history). Center it at 440 px wide, with a `panel` fill, 16 px corners, 12 px padding, and no border or shadow. Show only the search field and up to six visible text rows; let the menu shrink when there are fewer matches. No icons, divider, mode switcher, scrollbar, or other chrome.

The search field uses `card`, 8 px corners, 9 px vertical and 12 px horizontal padding, and the `muted` placeholder “Search…”. Leave 8 px between search and results. Rows have 8 px corners, 7 px vertical and 12 px horizontal padding, and 2 px between them; use `text` normally, and `selection` with `ember` text on the selected row. Use Inter 11 pt in both modes. The clipboard picker displays previews without their history IDs, but sends the full selected record to `cliphist decode`. Free-form input must not be returned as a clipboard selection.

## 6. SwayNC — notification center and toasts

Anchor both to the **upper right**, away from the left bar and the lower-right campfire. Use the same notification hierarchy in both: **title → body → optional action**, with time and related metadata secondary. Keep grouping, DND, inline replies, current dismissal/timeouts, and auto-hidden media controls.

| Element | Design |
|---|---|
| Control center | 400 wide × 568 high on the reference display, inset 16 from top and right. Use `panel`, 16 radius, no outer border, 16 inner padding, 12 between sections, and scroll the list rather than growing over the screen. On a smaller output, fit within the available height minus two 16 px insets where the compositor permits it. |
| Header and widgets | Title **Notifications** in 18/24 semibold, with the native title widget’s **Clear all** action. Keep the inhibitors widget and label its separate action **Clear inhibitors** so it is not confused with clearing notifications. Follow with DND, media if playing, and the list. Use `muted` for “No notifications,” 24 vertical padding, and no decorative artwork. |
| DND | 36-high control row; switch 44 × 24, 12 radius, 16 round thumb and 4 inset. Off: `card` track, `edge` outline, `muted` thumb. On: `signal` track, `void` thumb. Keep the text label and native state/keyboard semantics. |
| Media and groups | `card` background, 12 radius and padding, 8 related-item gap; media album art 48 × 48 at 8 radius when available. Use a 20 px group icon, `muted` count, and 36-high media controls. Activity uses `signal`, not amber. |
| History cards | `card` fill, 12 radius, 1 `line`, 12 padding, 8 between cards. Title 14/20 semibold `text`, body 14/20 `text`, timestamp 12/16 `muted`, 4 between title and body. Use a 32 px main image/icon, 16 px app badge, and 8 px icon-to-text gap. Keep the text column flexible and reserve room for close. |
| Toasts | 360 px visible card target, 16 px from top/right, 8 between cards. Use `panel`, 12 radius, and 1 `edge` for separation from wallpaper; repeat the card typography and padding. Apply the inset to the floating list/container, not once per card. The transparent GTK host may need a wider `notification-window-width` to accommodate CSS inset. |
| Critical alerts | `danger` title/icon and 2 px `danger` leading edge; use `danger-tint` as fill. Keep the body `text` and retain the distinct urgency semantics. Low priority uses the ordinary surface and `muted` metadata, not reduced whole-card opacity. |
| Close, actions, reply | Close target 36 × 36, 16 px glyph, 8 radius. Use shared secondary buttons for app actions, with 8 gap; use amber on the named primary action only if SwayNC/app markup actually distinguishes one. Reply field: 36 minimum height, 8 radius, `card` fill, `edge` outline, 12 horizontal padding, `ember` caret/focus. |

Set position and panel size in SwayNC’s JSON (`positionX`, `positionY`, `control-center-width`, `control-center-height`, `fit-to-screen`, and `control-center-margin-*`). Style `.control-center`, `.floating-notifications`, and child nodes in GTK CSS. Use app-side `transition-time` of 160 ms and 120 ms CSS state transitions; avoid a second layer animation on the same surface. Treat exact row height as a minimum: wrap message text and let embedded actions or media increase height.

## 7. SwayOSD — volume, brightness, microphone, Caps Lock

Use a bottom-center instrument readout. Set `topMargin = 0.96` for an approximately 32 px bottom inset on the reference display (4% on others). Target at least 264 px wide, content-driven height: the native 32 px icon plus 10 px padding top and bottom and the 1 px border produces about 54 px. Use `panel` fill, 1 `edge`, 12 radius, 12 px horizontal padding, and no shadow.

Keep the native 12 px row gap and 32 px icon. Use a 6 px high `line` meter and `signal` fill, 3 px radius on each, including segmented meters. Use `text` for the icon and numeric readout (13 px JetBrainsMono Nerd Font Propo); use `muted` for an off/mute state if CSS exposes it, keeping the native muted icon/label regardless. Caps Lock is a labeled state, not an error. Don’t change the backlight steps, volume limit, timeout, or OSD triggers. Use `window#osd` and `#container` for structure and GTK meter selectors for colors; don’t try to replace the app’s fixed item spacing through CSS.

## 8. Hyprlock

Use the wallpaper itself instead of the unlocked desktop screenshot. Keep the lock-screen backdrop sharp and at 80% brightness, with `void` as the background fallback. Hyprlock v0.9.7 only honors `brightness` when blur is enabled, so use a 20%-black full-screen shape behind the panel instead. This keeps the desktop contents out of the design and the lower-right scene visible. Keep the existing authentication and idle behavior.

- **Anchor:** center the stack horizontally and vertically on every output. Use `halign = center` and `valign = center` with no horizontal offset for the shape, labels, or password field.
- **Panel:** 640 × 384, `panel` fill at 92% opacity (`#14232CEB`), no outer border, 16 radius. Place the shape behind the controls using `zindex` so the clock, date, and password field stay opaque. No shadow or blur.
- **Clock and date:** 80 native font size, semibold Inter, `text`, centered at y = +100 relative to the panel center. Date at y = +8, size 24, Inter regular, `muted`. Use a 24-hour `HH:MM` clock, matching Waybar; use locale-aware weekday and date text. Hyprlock’s positive y is up.
- **Password:** 512 × 76, centered at y = −104, 12 radius, 3 px outline, `card` fill and `text` input. Use a readable native placeholder (“Password”), visible when empty. Center circular entry dots (`dots_center = true`, `dots_rounding = -1`, `dots_size = 0.22`, `dots_spacing = 0.25`); the unchanged ratios let the dots and their spacing grow with the taller field. Set outlines to `ember` normally, `signal` checking, `warning` with Caps Lock, and `danger` on failure; keep the native failure text. Leave Num Lock’s default behavior alone. Do not add a hint that reveals the user’s password or weaken authentication.

## 9. Shell dialogs, capture, and future components

The Hyprtoolkit palette remains in use by Polkit and logout progress. Map `background`, `base`, and `alternate_base` to `panel`, `card`, and `hover`; map both `text` and `bright_text` to `text`, and the two accents to `ember` and `signal`. Use radii 16/8, Inter and JetBrainsMono Nerd Font Propo, and native font sizes 11/9 for body/small text and 17/14/12 for headings. Leave `icon_theme` unchanged.

- **Polkit (`hyprpolkitagent`):** use the shared toolkit palette and fonts. Keep the agent’s 520 × 440 configured dialog size and 340 px password width, its native 36 px field, 20 px outer inset, 12 px content gaps, and 10 px action gap. Under v0.2.0, the app draws a flat backdrop; keep its actual outer shape and let the toolkit radius style native inner surfaces. Keep the action-details affordance and the native authentication messages. The status red and Caps Lock yellow are app-owned in this version.
- **Logout progress (`hyprshutdown`, when invoked):** use its native full-screen progress presentation with the shared Hyprtoolkit palette, typography, and 16 px rounding for the app-list frame. Keep its built-in 1 px amber frame and spacing; don’t change what logout does or turn it into a power menu.
- **Region capture (`slurp`, existing Print binding):** use `#080D128C` for the outside scrim, a 2 px `ember` selection outline, and `#80D3DE14` for a soft cyan selection fill. Keep the selection rectangle square for pixel alignment, normal drag/cancel behavior, and the existing `grim`/clipboard pipeline. Full-screen capture doesn’t need styling.
- **New panels, prompts, or pickers:** use the shared tokens first. A custom dialog starts with a `panel`, 16 radius, 1 `edge`, 20 padding, 12 content gap, 36-high controls, and 8 px action gaps. A small anchored popover uses 12 radius, 12 padding, and 8 row gaps. Use the nearest supported native style for third-party/portal dialogs; if a surface has no local style option, leave it native rather than applying a global GTK/Qt override or modifying authorization flows.

## 10. Where to apply it and how to check

The active configs for Waybar, Hyprland, SwayNC, and Hyprlock are Home Manager outputs. Change the declarative inputs in a later implementation, not the symlinks into `/nix/store`.

| Component | Source under `~/.config/home-manager/` |
|---|---|
| Waybar | `modules/waybar/style.css`; only the launcher command changes in `modules/waybar/default.nix` |
| Hyprland and region capture | `modules/hyprland/hyprland.lua` |
| Hyprpaper | `modules/hyprpaper/default.nix`; keep the existing wallpaper |
| Rofi and clipboard picker | `modules/hyprland/default.nix` (theme and package), `modules/hyprland/hyprland.lua` (bindings) |
| Shared Hyprtoolkit theme | `modules/hyprlauncher/default.nix`; manages `~/.config/hypr/hyprtoolkit.conf` only |
| SwayNC | `modules/swaync/default.nix` and `modules/swaync/style.css` |
| SwayOSD | `modules/swayosd/default.nix` and `modules/swayosd/style.css` |
| Hyprlock | `modules/hyprlock/default.nix` |

Keep this file’s token names and values canonical. If centralizing them in Nix later, have each module format the shared values for its own toolkit instead of inventing another palette. Mind alpha order: CSS/Slurp hex places alpha last (`#RRGGBBAA`); the toolkit’s documented `0xAARRGGBB` notation and Hyprland’s `rgba(RRGGBBAA)` notation are different. Don’t paste a value with alpha between formats unchanged.

**Acceptance checks**

1. Compare Waybar before and after: it has the same left rail, radius, widths, fonts, and modules. Only colors differ visually; check that the existing launcher button opens Rofi.
2. Check the app launcher and clipboard picker with the keyboard. Confirm that focus reads immediately, no icons or separator are shown, and clipboard previews omit IDs without breaking selection. Confirm dialog text and authentication status remain legible.
3. Compare normal and critical toasts with center cards. Check DND, empty state, a long wrapped notification, reply input, grouped cards, and the center with enough items to scroll.
4. Trigger brightness, volume, mute, microphone, and Caps Lock. Check the OSD stays unobtrusive, and its track, filled portion, and text remain distinguishable.
5. Check the wallpaper’s bright and dark regions behind overlays. On the lock screen, check date, password, checking/failure cues, Caps Lock, and unlock. Confirm that the panel is centered with no outer border and that the password field retains its state cues.
6. Open and close a tiled window next to another. The tiled layout should ease into place without bouncing. Drag a floating window and check that it flexes while tiled windows stay rigid.

**Source references:** [Rofi themes](https://github.com/davatorium/rofi/blob/2.1.1/doc/rofi-theme.5.markdown), [Hyprtoolkit settings](https://wiki.hypr.land/hypr-ecosystem/user/hyprtoolkit/), [SwayNC v0.12.6 stylesheet](https://github.com/ErikReider/SwayNotificationCenter/blob/v0.12.6/data/style/style.scss), [SwayOSD v0.3.2 window](https://github.com/ErikReider/SwayOSD/blob/v0.3.2/src/server/osd_window.rs), [Hyprlock widgets](https://wiki.hypr.land/hypr-ecosystem/user/hyprlock/), [Polkit v0.2.0 dialog](https://github.com/hyprwm/hyprpolkitagent/blob/v0.2.0/src/ui/Dialog.cpp), and [Hyprshutdown v0.1.2 UI](https://github.com/hyprwm/hyprshutdown/blob/v0.1.2/src/ui/UI.cpp).
