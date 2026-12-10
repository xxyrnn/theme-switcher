# Theme Switcher

There are also themes for `foot`, `waybar`, `swaync` and `zed`. `waybar` and hyprland's plugin
`hyprbars` also have different configs. \
To use them, just add the following code to [`apply-theme.sh`](/apply-theme.sh):

```bash
# hyprpm
# NOTE: make sure this always stays before `hyprctl reload` or hyprland plugin configurations
# will not be reloaded
ln -sf "$CONFIGS/hypr/hyprbars.lua" "$CONFIG_DIR/hypr/modules/plugins/hyprbars.lua"

# waybar
ln -sf "$COLORSCHEMES/colors.css" "$CONFIG_DIR/waybar/colors.css"
ln -sf "$CONFIGS/waybar/config.jsonc" "$CONFIG_DIR/waybar/config.jsonc"
ln -sf "$CONFIGS/waybar/style.css" "$CONFIG_DIR/waybar/style.css"
pkill waybar && waybar &

# foot
ln -sf "$COLORSCHEMES/foot.ini" "$CONFIG_DIR/foot/colors.ini"
pkill -SIGUSR1 foot

# swaync
ln -sf "$COLORSCHEMES/colors.css" "$CONFIG_DIR/swaync/colors.css"
swaync-client --reload-css

# zed
ln -sf "$COLORSCHEMES/zed.json" "$CONFIG_DIR/zed/themes/colors.json"
```

On my system I set Qt to follow the GTK3 theme, but if you prefer to use `qt6ct`, add the
following code to [`apply-theme.sh`](/apply-theme.sh):

```bash
# qt
# NOTE: make sure this stays before quickshell, otherwise it will keep using the previous qt colors
ln -sf "$COLORSCHEMES/qt6ct.conf" "$CONFIG_DIR/qt6ct/colors/xyrn.conf"
```

## TODO

- complete theme generator (by following instructions in
[`theme_generator/README.md`](/theme_generator/README.md))
