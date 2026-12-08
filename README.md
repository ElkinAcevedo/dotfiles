# dotfiles (Hyprland en Arch)

Mi configuración de escritorio con Hyprland. En `~/.config/...` las carpetas son symlinks a este repo, así que lo que edito queda aquí.

## Qué hay configurado

| Carpeta | Qué es | Detalles |
|---|---|---|
| `config/hypr/hyprland.lua` | Hyprland (config en Lua) | Layout dwindle, sin gaps, bordes morados degradados, esquinas redondeadas (10), blur, ventanas inactivas al 80 % de opacidad. Teclado `us`. Al iniciar lanza hyprpaper, hypridle y dunst. |
| `config/hypr/hyprpaper.conf` | Fondo de pantalla | `fondo2.png` en `eDP-1`. Los fondos están en la misma carpeta. |
| `config/hypr/hypridle.conf` | Inactividad | 10 min: bloquea · 10,5 min: apaga pantalla · 30 min: suspende y luego hiberna. |
| `config/waybar/` | Barra superior | Workspaces (● / ○) a la izquierda, reloj al centro, volumen, red y batería a la derecha. Estilo en `style.css`. |
| `config/kitty/` | Terminal | Tema Base2Tone Cave Dark (`current-theme.conf`). |
| `config/yazi/` | Gestor de archivos en terminal | Tema rose-pine-moon (en `flavors/`). |
| `config/fastfetch/` | Info del sistema | Logo pequeño a la izquierda. |
| `local/bin/battery-warn` + `config/systemd/user/battery-warn.service` | Aviso de batería baja | Notifica al 20, 15 y 10 %. Corre como servicio de usuario. |
| `etc/systemd/sleep.conf.d/hibernar.conf` | Sistema | Tras 1 h suspendido, hiberna. |
| `pkglist.txt` / `aur.txt` | Paquetes | Lo que tengo instalado (pacman / AUR). |

nvim está en su propio repo (`nvim-config`); `install.sh` lo clona.

### Atajos principales (tecla principal = `ALT`)

| Atajo | Acción |
|---|---|
| `ALT + Q` | Terminal (kitty) |
| `ALT + R` | Lanzador de apps (wofi) |
| `ALT + E` | Gestor de archivos (dolphin) |
| `ALT + F` | Firefox |
| `ALT + S` | Spotify |
| `ALT + C` | Cerrar ventana |
| `ALT + SHIFT + C` | Matar ventana |
| `ALT + V` | Flotante sí/no |
| `ALT + J` | Cambiar división |
| `ALT + B` / `ALT + SHIFT + B` | Abrir / cerrar waybar |
| `ALT + 1..0` | Ir a workspace |
| `ALT + SHIFT + 1..0` | Mover ventana a workspace |
| `ALT + T` / `ALT + SHIFT + T` | Workspace especial / mover ventana ahí |
| `ALT + TAB` | Workspace anterior |
| `ALT + M` | Salir de Hyprland |
| `Print` | Captura completa a `~/Pictures` |
| `CTRL + Print` | Captura de región a `~/Pictures` |
| `SHIFT + Print` | Captura de región al portapapeles |

## Opción 1: restaurar todo con el script
```sh
sudo pacman -S --needed git
git clone https://github.com/ElkinAcevedo/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```
Instala los paquetes y yay, crea los symlinks (si ya existe una carpeta la renombra a `.bak-<fecha>`), copia `hibernar.conf`, clona nvim y activa el aviso de batería.
Con `./install.sh --enlaces` solo crea los symlinks, sin instalar nada.

## Opción 2: copiar solo lo que quieras, a mano
No necesitas el script: cada carpeta de `config/` va tal cual en `~/.config/`. Por ejemplo, solo waybar:
```sh
sudo pacman -S --needed waybar
cp -r ~/dotfiles/config/waybar ~/.config/
```
Lo mismo con `kitty`, `yazi`, `fastfetch` o `hypr`. Fuera de `config/`:
- `local/bin/battery-warn` → `~/.local/bin/`, y el `.service` → `~/.config/systemd/user/`, luego `systemctl --user enable --now battery-warn`
- `etc/systemd/sleep.conf.d/hibernar.conf` → `/etc/systemd/sleep.conf.d/` (con sudo)

Ojo: con `cp` las copias ya no se sincronizan con el repo. Si quieres que sí, usa `ln -s ~/dotfiles/config/waybar ~/.config/waybar` en vez de `cp`.

Para ver qué paquete necesita cada cosa, busca en `pkglist.txt`. Waybar usa Nerd Fonts para los iconos y `pavucontrol` al hacer clic en el volumen.

## Notas
- `hypr/hyprpaper.conf` tiene la ruta `/home/elkin`. Si cambias de usuario, edítala.

## Guardar cambios
```sh
cd ~/dotfiles
pacman -Qqen > pkglist.txt; pacman -Qqem | grep -v -- -debug > aur.txt  # si instalaste paquetes
git add -A && git commit -m "actualizar" && git push
```
