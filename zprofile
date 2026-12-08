# Hyprland autostart
if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" -eq 1 ]; then
    exec start-hyprland
fi

EXPORT EDITOR = nvim 

hyprctl keyword input:kb_options caps:ctrl_modifier
