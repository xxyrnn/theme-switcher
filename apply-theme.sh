#!/usr/bin/env bash

######################
### apply-theme.sh ###
######################

if [ "$#" -ne 1 ]; then
    echo "Usage: apply-theme.sh <theme_name>" >&2
    exit 1
fi

THEME="$1"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
THEME_PATH="$CONFIG_DIR/themes/$THEME"

COLORSCHEMES="$THEME_PATH/colorschemes"
CONFIGS="$THEME_PATH/configs"

notify-send "Changing Theme" "Applying: $THEME"

# change wallpaper
awww img "$THEME_PATH/wallpaper.jpg" --transition-type center --transition-fps 60 --transition-step 255
ln -sf "$THEME_PATH/wallpaper.jpg" "$CONFIG_DIR/hypr/hyprlock/wallpaper" # make it available to hyprlock

# hyprpm
# NOTE: make sure this always stays before `hyprctl reload` or hyprland plugin configurations will not be reloaded
# ln -sf "$CONFIGS/hypr/hyprbars.lua" "$CONFIG_DIR/hypr/modules/plugins/hyprbars.lua"

# hyprland
ln -sf "$CONFIGS/hypr/looks.lua" "$CONFIG_DIR/hypr/modules/looks.lua"
ln -sf "$COLORSCHEMES/hyprland.lua" "$CONFIG_DIR/hypr/modules/colors.lua"
ln -sf "$COLORSCHEMES/hyprland.conf" "$CONFIG_DIR/hypr/modules/colors.conf" # hyprlock still uses hyprlang
hyprctl reload

# gtk
ln -sf "$COLORSCHEMES/gtk3.css" "$CONFIG_DIR/gtk-3.0/gtk.css"
ln -sf "$COLORSCHEMES/gtk4.css" "$CONFIG_DIR/gtk-4.0/gtk.css"
systemctl --user restart xdg-desktop-portal-gtk xdg-desktop-portal

# qt
# NOTE: make sure this stays before quickshell, otherwise it will keep using the previous qt colors
ln -sf "$COLORSCHEMES/qt6ct.conf" "$CONFIG_DIR/qt6ct/colors/xyrn.conf"

# quickshell
PREV_THEME=$(cat "$CONFIG_DIR/themes/current_theme")
qs kill -c "$PREV_THEME" && qs -c "$THEME" -d

# kitty
ln -sf "$COLORSCHEMES/kitty.conf" "$CONFIG_DIR/kitty/colors.conf"
pkill -SIGUSR1 kitty

# rofi
# TODO: rofi configs
# ln -sf "$CONFIGS/rofi/config.rasi" "$CONFIG_DIR/rofi/config.rasi"
# ln -sf "$CONFIGS/rofi/style.rasi" "$CONFIG_HOME/rofi/style.rasi"
ln -sf "$COLORSCHEMES/colors.rasi" "$CONFIG_DIR/rofi/colors.rasi"

# luciole
ln -sf "$COLORSCHEMES/luciole.toml" "$CONFIG_DIR/luciole/colors.toml"

# firefox and thunderbird (through pywalfox)
ln -sf "$COLORSCHEMES/pywalfox.json" "$HOME/.cache/wal/colors.json"
pywalfox update

# TODO: zathura

# nvim
ln -sf "$CONFIGS/nvim/xyrn.lua" "$CONFIG_DIR/nvim/lua/plugins/xyrn.lua"

# helix
ln -sf "$COLORSCHEMES/helix.toml" "$CONFIG_DIR/helix/themes/xyrn.toml"

# micro
ln -sf "$COLORSCHEMES/colors.micro" "$CONFIG_DIR/micro/colorschemes/xyrn.micro"

# vscode
ln -sf "$COLORSCHEMES/code.json" "$HOME/.vscode/extensions/xyrn.xyrn-1.0.0/themes/xyrn.json"

# obsidian
ln -sf "$COLORSCHEMES/obsidian.css" "$HOME/.obsidian-template/.obsidian/snippets/xyrn.css"

echo "$THEME" > "$CONFIG_DIR/themes/current_theme"

notify-send "Theme Applied" "New theme: $THEME"
