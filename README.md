# Theme Switcher

There are also themes for `foot`, `waybar`, `swaync` and `zed`.
`waybar` also has different configs. \
To use them, just add this code to [`apply-theme.sh`](/apply-theme.sh):

```bash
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

## TODO

- complete theme generator (following instructions in [`theme_generator/README.md`](/theme_generator/README.md))
