# Arch Hyprland Dotfiles

A minimal, monochrome Hyprland desktop rice for Arch Linux — Tokyo Night palette, flat waybar, and a custom rofi launcher.

![Desktop](screenshots/desktop.png)

<details>
<summary>More screenshots</summary>

| Rofi | Terminal | Thunar | Wlogout |
|------|----------|--------|---------|
| ![Rofi](screenshots/rofi.png) | ![Terminal](screenshots/terminal.png) | ![Thunar](screenshots/thunar.png) | ![Wlogout](screenshots/wlogout.png) |

</details>

---

## Stack

| Role | App |
|------|-----|
| Compositor | [Hyprland](https://hyprland.org) (Lua config) |
| Status bar | [Waybar](https://github.com/Alexays/Waybar) |
| App launcher | [Rofi](https://github.com/davatorium/rofi) |
| Terminal | [Foot](https://codeberg.org/dnkl/foot) |
| File manager | [Thunar](https://docs.xfce.org/xfce/thunar/start) |
| Shell | Zsh + [Starship](https://starship.rs) |
| Wallpaper daemon | [awww](https://github.com/heyjuvi/awww) |
| Screen capture | [Grim](https://sr.ht/~emersion/grim/) + [Slurp](https://github.com/emersion/slurp) |
| Lock screen | [Hyprlock](https://github.com/hyprwm/hyprlock) |
| Power menu | [Wlogout](https://github.com/ArtsyMacaw/wlogout) |
| Night light | [Hyprsunset](https://github.com/hyprwm/hyprsunset) |
| System fetch | [Fastfetch](https://github.com/fastfetch-cli/fastfetch) |
| GTK theme | [adw-gtk3-dark](https://github.com/lassekongo83/adw-gtk3) |
| Icon theme | [Papirus-Dark](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme) |
| Cursor theme | [Qogir](https://github.com/vinceliuice/Qogir-icon-theme) |
| Fonts | JetBrainsMono Nerd Font · Inter Variable · Symbols Nerd Font |

---

## Repository layout

```
rice-configs/
├── install.sh               ← installer / remover script
├── wallpaper.jpg
├── hyprland/                ← Hyprland Lua config (see hyprland/README.md)
│   ├── hyprland.lua         ← main entry point (default settings)
│   ├── monitors.lua         ← monitor layout & workspace assignments ⚠
│   ├── binds.lua            ← keybindings ⚠
│   ├── autostart.lua        ← env vars & startup programs ⚠
│   ├── rules.lua            ← window rules
│   └── style.lua            ← look & feel overrides
├── screenshots/
└── .config/
    ├── fastfetch/
    ├── foot/
    ├── gtk-3.0/
    ├── gtk-4.0/
    ├── rofi/
    ├── starship.toml
    ├── waybar/
    ├── wlogout/
    └── .zshrc
```

> **⚠ Read [hyprland/README.md](hyprland/README.md) before using the Hyprland config.** Several files are
> written for the author's specific hardware and will need adjustment on your machine.

---

## Installation

> **Prerequisites:** Arch Linux with Hyprland already installed.  
> `install.sh` does **not** install Hyprland — do that yourself first:
> ```bash
> sudo pacman -S hyprland
> ```

### Install

```bash
git clone https://github.com/k1ran-b/arch-hyprland-dotfiles.git
cd rice-configs
chmod +x install.sh
./install.sh
# or explicitly:
./install.sh install
```

The installer will:
1. Install all required packages via **pacman** (and **yay/paru** for AUR packages)
2. **Back up** your existing configs to `~/.config-backup-<timestamp>`
3. **Symlink** every config from this repo into `~/.config/` and `~/.config/hypr/`
4. Copy the wallpaper to `~/Pictures/Wallpapers/`
5. Set **zsh** as your default shell

### Remove / Restore

```bash
./install.sh remove
```

Removes all symlinks created by the installer and restores your most recent backup automatically.

---

## Dependencies

All dependencies are installed automatically by `install.sh`. Here is the full list for reference:

**pacman**
```
grim  slurp  hyprsunset  brightnessctl  playerctl  wireplumber  ddcutil
waybar  rofi-wayland  foot  thunar  hyprlock  wlogout
ttf-jetbrains-mono-nerd  ttf-inter-variable  ttf-nerd-fonts-symbols-common
papirus-icon-theme  adw-gtk3  pavucontrol
networkmanager  nm-connection-editor  btop
zsh  zsh-autosuggestions  zsh-syntax-highlighting  starship  fastfetch
```

**AUR** (requires yay or paru)
```
awww  qogir-cursor-theme
```

---

## Customisation

- **Waybar:** edit `.config/waybar/config.jsonc` and `style.css`
- **Rofi theme:** `.config/rofi/themes/monochrome.rasi`
- **Terminal colours:** `.config/foot/foot.ini`
- **Shell prompt:** `.config/starship.toml`
- **Hyprland look & feel:** `hyprland/hyprland.lua` (animations, gaps, borders, input)
- **Monitor-specific / keybinds / autostart:** see [hyprland/README.md](hyprland/README.md)

---

## License

Do whatever you want with it. No attribution required.

