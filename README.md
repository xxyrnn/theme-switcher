# Theme Switcher

## Installation

1. Clone the repo into `~/.config/themes` by running the following command:

    ```bash
    git clone https://github.com/xxyrnn/theme-switcher ~/.config/themes
    ```

2. Get the Quickshell configuration from my [dotfiles](https://github.com/xxyrnn/dotfiles/tree/main/.config))
   and place it into `~/.config/`

## Usage

Add a keybinding to your window manager's/compositor's configuration:

### Hyprland <= 0.54.0

```hyprlang
bind = $mainMod, T, exec, $HOME/.config/themes/rofi-launcher.sh
```

### Hyprland >= 0.55.0

```lua
hl.bind(main_mod .. " + T", hl.dsp.exec_cmd("~/.config/themes/rofi-launcher.sh"))
```

### Niri

```kdl
binds {
    Mod+T { spawn "~/.config/themes/rofi-launcher.sh"; }
}
```

### Sway / i3

```conf
bindsym $mod+t exec ~/.config/themes/rofi-launcher.sh
```

After adding the keybinding, use it to select one of the themes and it will be passed to
`apply-theme.sh`, which will link the various files to the correct locations. \
Do this again every time you want to change your theme.

## Showcase

### Catppuccin (own variation)

![Catppuccin Screenshot](https://github.com/user-attachments/assets/51da0612-4e51-439e-9489-1b27e2317656)

### Matrix

![Matrix Screenshot](https://github.com/user-attachments/assets/b7e0fd57-522c-4132-a6c5-97846833302a)

### Nord (own variation)

![Nord Screenshot](https://github.com/user-attachments/assets/b6256123-f721-446d-bc63-4ddf0f52d0fa)

### Samurai

![Samurai Screenshot](https://github.com/user-attachments/assets/2c660e36-47dd-44c8-91de-c7d4d417aa44)

### Vaporwave

![Vaporwave Screenshot](https://github.com/user-attachments/assets/f89ff278-c9b7-458d-9f54-b9ff9c77641c)

## More Available Colorschemes / Configs

Add the following snippets to [`apply-theme.sh`](/apply-theme.sh) to use them.

### hyprpm

```bash
ln -sf "$CONFIGS/hypr/hyprbars.lua" "$CONFIG_DIR/hypr/modules/plugins/hyprbars.lua"
```

> [!WARNING]
> Make sure this stays before `hyprctl reload`, otherwise the plugin config will not
> be reloaded.

### waybar

```bash
ln -sf "$COLORSCHEMES/colors.css" "$CONFIG_DIR/waybar/colors.css"
ln -sf "$CONFIGS/waybar/config.jsonc" "$CONFIG_DIR/waybar/config.jsonc"
ln -sf "$CONFIGS/waybar/style.css" "$CONFIG_DIR/waybar/style.css"
pkill waybar && waybar &
```

### foot

```bash
ln -sf "$COLORSCHEMES/foot.ini" "$CONFIG_DIR/foot/colors.ini"
pkill -SIGUSR1 foot
```

### swaync

```bash
ln -sf "$COLORSCHEMES/colors.css" "$CONFIG_DIR/swaync/colors.css"
swaync-client --reload-css
```

### zed

```bash
ln -sf "$COLORSCHEMES/zed.json" "$CONFIG_DIR/zed/themes/colors.json"
```

### qt6ct

On Arch Linux you can set Qt to follow the GTK3 theme by installing the `qadwaitadecorations-qt6`
package and setting the `QT_QPA_PLATFORMTHEME` environment variable to `gtk3`. \
If instead you prefer to use `qt6ct`, use this snippet:

```bash
ln -sf "$COLORSCHEMES/qt6ct.conf" "$CONFIG_DIR/qt6ct/colors/xyrn.conf"
```

> [!WARNING]
> Make sure this stays before `quickshell`, otherwise the menus in the bar will keep using the
> previous `qt6ct` colorscheme.
