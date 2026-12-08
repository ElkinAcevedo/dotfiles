#!/usr/bin/env bash
# Restaura la config de Hyprland en un Arch recién instalado.
# Uso: ./install.sh            (todo)
#      ./install.sh --enlaces  (solo crea los symlinks)
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"

enlazar() { # enlazar <origen en repo> <destino>
    mkdir -p "$(dirname "$2")"
    if [ -e "$2" ] && [ ! -L "$2" ]; then mv "$2" "$2.bak-$(date +%s)"; fi
    ln -sfn "$1" "$2"
}

enlaces() {
    for d in "$DIR"/config/*/; do
        n=$(basename "$d")
        [ "$n" = systemd ] && continue
        enlazar "$DIR/config/$n" "$HOME/.config/$n"
    done
    enlazar "$DIR/config/systemd/user/battery-warn.service" "$HOME/.config/systemd/user/battery-warn.service"
    enlazar "$DIR/local/bin/battery-warn" "$HOME/.local/bin/battery-warn"
}

if [ "${1:-}" = --enlaces ]; then enlaces; exit; fi

sudo pacman -Syu --needed - < "$DIR/pkglist.txt"
if ! command -v yay >/dev/null; then
    tmp=$(mktemp -d); git clone https://aur.archlinux.org/yay.git "$tmp/yay"
    (cd "$tmp/yay" && makepkg -si --noconfirm)
fi
grep -v '^yay$' "$DIR/aur.txt" | yay -S --needed - || true

enlaces
sudo install -Dm644 "$DIR/etc/systemd/sleep.conf.d/hibernar.conf" /etc/systemd/sleep.conf.d/hibernar.conf
[ -d "$HOME/.config/nvim" ] || git clone https://github.com/ElkinAcevedo/nvim-config.git "$HOME/.config/nvim"
systemctl --user daemon-reload
systemctl --user enable --now battery-warn.service
echo "Listo. Cierra sesión y entra a Hyprland."
