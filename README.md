# dotfiles (Hyprland en Arch)

Mi configuración de escritorio con Hyprland. En `~/.config/...` las carpetas son symlinks a este repo, así que lo que edito queda aquí.

## Capturas

![Escritorio con waybar](capturas/escritorio.png)
*Escritorio: waybar arriba (workspaces, reloj, volumen, red, batería) y fondo con hyprpaper.*

![fastfetch en kitty](capturas/fastfetch.png)
*kitty con fastfetch.*

![Neovim](capturas/nvim.png)
*Neovim con LSP (clangd).*

![yazi](capturas/yazi.png)
*yazi con tema rose-pine-moon y vista previa de PDF.*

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
| `zprofile` → `~/.zprofile` | Arranque | Al entrar en tty1 lanza Hyprland solo (`start-hyprland`). No hay gestor de inicio de sesión gráfico. Requiere zsh como shell. |
| `zshrc` → `~/.zshrc` | Shell | Prompt corto estilo fish con rama de git y hora, fastfetch al abrir la terminal (logo en `config/fastfetch/logo.png`), historial y `ls` con iconos usando eza (`ls`, `ll`, `la`, `tree`). |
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

## Antes de empezar (sirve con instalación manual o con archinstall)
El repo no instala Arch: empieza cuando ya tienes el sistema base arrancando. Da igual si lo instalaste a mano (guía de la wiki) o con `archinstall`. Necesitas:
1. Arch instalado y arrancando, con bootloader (aquí uso GRUB) y `linux`, `linux-firmware`, `base`, `base-devel`.
2. Tu usuario con `sudo` funcionando.
3. Internet (abajo explico cómo lo tengo yo).
4. zsh como shell: `chsh -s /usr/bin/zsh`. Si no, `.zprofile` no se lee y Hyprland no arranca solo.

## Opción 1: restaurar todo con el script
```sh
sudo pacman -S --needed git
git clone https://github.com/ElkinAcevedo/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```
Instala los paquetes y yay, crea los symlinks (si ya existe una carpeta la renombra a `.bak-<fecha>`), clona nvim y activa el aviso de batería.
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

## Configurar a mano (depende del equipo/instalación)
El script no toca esto a propósito: cambia según el hardware o la instalación, y hacerlo mal puede dejar el sistema sin arrancar.

- **Hibernación.** En este equipo: swapfile de 16G en `/swapfile`, `resume=UUID=...` en los parámetros del kernel y hook `systemd` en `/etc/mkinitcpio.conf`. En una instalación nueva el UUID cambia: crea el swap (≥ tu RAM), añade `resume=` al bootloader, `sudo mkinitcpio -P`, prueba `systemctl hibernate` y **solo entonces** copia `etc/systemd/sleep.conf.d/hibernar.conf` a `/etc/systemd/sleep.conf.d/`. Sin eso, la suspensión de hypridle a los 30 min falla.
- **Monitor.** `hyprpaper.conf` usa `eDP-1` (pantalla del portátil, 1366x768). Mira el nombre con `hyprctl monitors` y ajústalo; si usas monitor externo, añade su `hl.monitor` en `hyprland.lua`.
- **Ruta del usuario.** `hyprpaper.conf` tiene `/home/elkin`. Cambia si tu usuario es otro.
- **Drivers de GPU.** Este equipo es Intel Iris Xe (`mesa`, `vulkan-intel`). Con NVIDIA hay que instalar sus drivers y variables extra para Hyprland.
- **Teclado.** `kb_layout = "us"` en `hyprland.lua`. Cámbialo si el teclado es otro (p. ej. `latam`, `es`).
- **Red.** Uso `iwd` + `systemd-networkd` + `systemd-resolved` (sin NetworkManager). En una instalación manual:
  - Crea `/etc/systemd/network/25-wireless.network` con `[Match] Name=wlan0` y `[Network] DHCP=yes` (mira el nombre de tu interfaz con `ip link`).
  - `sudo systemctl enable --now iwd systemd-networkd systemd-resolved`.
  - `sudo ln -sf /run/systemd/resolve/stub-resolv.conf /etc/resolv.conf`.
  - Conéctate con `iwctl`.
- **Bluetooth.** `sudo systemctl enable --now bluetooth`.
- **Audio.** `pipewire`, `pipewire-pulse` y `wireplumber` vienen en `pkglist.txt` y arrancan solos por usuario.
- **Bootloader, zona horaria, idioma y hostname.** Son parte de instalar Arch (manual o archinstall), no de este repo.
- **Claves y cuentas.** Claves SSH y `gh auth login` (no se guardan aquí por seguridad).
- **Gestor de archivos.** `ALT + E` abre dolphin, que no está instalado: instálalo o cambia `fileManager` en `hyprland.lua`.

## Guardar cambios
```sh
cd ~/dotfiles
pacman -Qqen > pkglist.txt; pacman -Qqem | grep -v -- -debug > aur.txt  # si instalaste paquetes
git add -A && git commit -m "actualizar" && git push
```
