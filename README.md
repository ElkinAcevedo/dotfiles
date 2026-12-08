# dotfiles (Hyprland)

Config de Hyprland, waybar, kitty, yazi, fastfetch, hypridle/hyprpaper y el aviso de batería.
Los archivos en `~/.config/...` son symlinks a este repo: lo que edites queda aquí.

## Restaurar tras formatear (Arch)
```sh
sudo pacman -S --needed git
git clone https://github.com/ElkinAcevedo/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

## Guardar cambios
```sh
cd ~/dotfiles
pacman -Qqen > pkglist.txt; pacman -Qqem | grep -v -- -debug > aur.txt  # si instalaste paquetes
git add -A && git commit -m "actualizar" && git push
```

nvim va en su propio repo (`nvim-config`), install.sh lo clona.
Nota: `hypr/hyprpaper.conf` usa la ruta `/home/elkin`; si cambias de usuario, edítala.
