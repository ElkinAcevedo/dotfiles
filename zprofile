export EDITOR=nvim

# Hyprland autostart (exec reemplaza la shell: nada después de esto se ejecuta)
if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" -eq 1 ]; then
    exec start-hyprland
fi
