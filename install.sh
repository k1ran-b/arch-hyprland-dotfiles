#!/usr/bin/env bash
# =============================================================================
#  rice-configs — install / remove script
#  Arch Linux · Hyprland rice by k1ran
# =============================================================================
#
#  Usage:
#    ./install.sh           # install (default)
#    ./install.sh install   # install
#    ./install.sh remove    # restore backups / unlink configs
#
# =============================================================================

set -euo pipefail

# ── colours ──────────────────────────────────────────────────────────────────
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m' # No Color

info()    { echo -e "${BLUE}[INFO]${NC}  $*"; }
success() { echo -e "${GREEN}[OK]${NC}    $*"; }
warn()    { echo -e "${YELLOW}[WARN]${NC}  $*"; }
error()   { echo -e "${RED}[ERROR]${NC} $*"; }
header()  { echo -e "\n${BOLD}${CYAN}══ $* ══${NC}"; }

# ── paths ─────────────────────────────────────────────────────────────────────
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="$REPO_DIR/.config"
HYPR_SRC="$REPO_DIR/hyprland"
WALLPAPER_SRC="$REPO_DIR/wallpaper.jpg"

BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d_%H%M%S)"
HYPR_DEST="$HOME/.config/hypr"
WALLPAPER_DEST="$HOME/Pictures/Wallpapers/wallpaper.jpg"

# ── dependency list ───────────────────────────────────────────────────────────
# Inferred from the config files in this repo:
#   binds.lua        → grim, slurp, ddcutil, hyprsunset, brightnessctl, playerctl, wpctl (wireplumber)
#   autostart.lua    → hyprsunset, waybar, awww (animated wallpaper daemon)
#   waybar/config    → pavucontrol, nm-connection-editor (networkmanager), btop
#   waybar/config    → Papirus-Dark icon theme, Inter & Symbols Nerd Font
#   rofi/config      → rofi, Inter font
#   wlogout/layout   → wlogout, hyprlock
#   .zshrc           → zsh, zsh-autosuggestions, zsh-syntax-highlighting, starship
#   fastfetch        → fastfetch
#   foot.ini         → foot, JetBrainsMono Nerd Font
#   gtk settings     → adw-gtk3, papirus-icon-theme, qogir-cursor-theme (AUR)
#   hyprland.lua     → foot (terminal), thunar (file manager), rofi
#
# NOTE: hyprland itself is intentionally NOT listed here — install it separately.

PACMAN_DEPS=(
    # Wayland / compositor tools
    grim
    slurp
    hyprsunset
    brightnessctl
    playerctl
    wireplumber       # provides wpctl
    ddcutil

    # Status bar
    waybar

    # App launcher
    rofi-wayland

    # Terminal
    foot

    # File manager
    thunar

    # Lock / logout
    hyprlock
    wlogout

    # Fonts
    ttf-jetbrains-mono-nerd
    ttf-inter-variable           # Inter font; fallback: ttf-inter (AUR)
    ttf-nerd-fonts-symbols-common

    # Icons & GTK theme
    papirus-icon-theme
    adw-gtk3

    # Audio
    pavucontrol

    # Network
    networkmanager
    nm-connection-editor

    # System monitor
    btop

    # Shell
    zsh
    zsh-autosuggestions
    zsh-syntax-highlighting
    starship

    # Fetch / info
    fastfetch
)

AUR_DEPS=(
    # Animated wallpaper daemon
    awww
    # Qogir cursor theme
    qogir-cursor-theme
    # DDC/CI utility (some setups need the AUR build)
    # ddcutil  # already in PACMAN_DEPS; remove one if conflicts
)

# ── helpers ───────────────────────────────────────────────────────────────────
check_arch() {
    if ! command -v pacman &>/dev/null; then
        error "This script is designed for Arch Linux (pacman not found)."
        exit 1
    fi
}

has_aur() {
    command -v yay &>/dev/null || command -v paru &>/dev/null
}

aur_helper() {
    if command -v yay &>/dev/null;  then echo "yay"
    elif command -v paru &>/dev/null; then echo "paru"
    else echo ""; fi
}

backup_file() {
    local src="$1"
    if [[ -e "$src" || -L "$src" ]]; then
        local rel="${src#"$HOME/"}"
        local dst="$BACKUP_DIR/$rel"
        mkdir -p "$(dirname "$dst")"
        cp -a "$src" "$dst"
        info "Backed up: ~/${rel}"
    fi
}

link_config() {
    # link_config <repo-src> <dest>
    local src="$1"
    local dst="$2"

    mkdir -p "$(dirname "$dst")"

    # Remove existing file, dir, or dangling/valid symlink before linking.
    # Use -n with ln so it never follows an existing directory symlink and
    # places the link *inside* it instead of replacing it.
    if [[ -e "$dst" || -L "$dst" ]]; then
        rm -rf "$dst"
    fi
    ln -sfn "$src" "$dst"
    success "Linked: $dst  →  $src"
}

# ── install ───────────────────────────────────────────────────────────────────
do_install() {
    header "rice-configs installer"
    check_arch

    # ── 1. Install pacman packages ────────────────────────────────────────────
    header "Installing pacman packages"
    local missing_pacman=()
    for pkg in "${PACMAN_DEPS[@]}"; do
        if ! pacman -Qi "$pkg" &>/dev/null; then
            missing_pacman+=("$pkg")
        fi
    done

    if [[ ${#missing_pacman[@]} -gt 0 ]]; then
        info "Installing: ${missing_pacman[*]}"
        sudo pacman -S --needed --noconfirm "${missing_pacman[@]}" || {
            warn "Some packages failed to install — they may have different names on your system."
        }
    else
        success "All pacman packages already installed."
    fi

    # ── 2. Install AUR packages ───────────────────────────────────────────────
    header "Installing AUR packages"
    local helper
    helper="$(aur_helper)"

    if [[ -z "$helper" ]]; then
        warn "No AUR helper (yay / paru) found. Skipping AUR packages: ${AUR_DEPS[*]}"
        warn "Install yay or paru and re-run, or install them manually."
    else
        local missing_aur=()
        for pkg in "${AUR_DEPS[@]}"; do
            if ! pacman -Qi "$pkg" &>/dev/null; then
                missing_aur+=("$pkg")
            fi
        done

        if [[ ${#missing_aur[@]} -gt 0 ]]; then
            info "Installing via $helper: ${missing_aur[*]}"
            "$helper" -S --needed --noconfirm "${missing_aur[@]}" || {
                warn "Some AUR packages failed to install."
            }
        else
            success "All AUR packages already installed."
        fi
    fi

    # ── 3. Backup existing configs ────────────────────────────────────────────
    header "Backing up existing configs"
    mkdir -p "$BACKUP_DIR"

    local configs_to_backup=(
        "$HOME/.config/hypr"
        "$HOME/.config/waybar"
        "$HOME/.config/rofi"
        "$HOME/.config/foot"
        "$HOME/.config/fastfetch"
        "$HOME/.config/gtk-3.0"
        "$HOME/.config/gtk-4.0"
        "$HOME/.config/wlogout"
        "$HOME/.config/starship.toml"
        "$HOME/.zshrc"
    )

    for item in "${configs_to_backup[@]}"; do
        backup_file "$item"
    done

    success "Backups saved to: $BACKUP_DIR"

    # ── 4. Install config files ───────────────────────────────────────────────
    header "Installing config files"

    # Hyprland — link the whole hyprland directory as ~/.config/hypr
    link_config "$HYPR_SRC" "$HYPR_DEST"

    # All .config subdirectories / files
    for item in "$CONFIG_SRC"/*/; do
        local name
        name="$(basename "$item")"
        link_config "$item" "$HOME/.config/$name"
    done

    # .zshrc lives inside .config/ in this repo
    if [[ -f "$CONFIG_SRC/.zshrc" ]]; then
        link_config "$CONFIG_SRC/.zshrc" "$HOME/.zshrc"
    fi

    # starship.toml
    if [[ -f "$CONFIG_SRC/starship.toml" ]]; then
        link_config "$CONFIG_SRC/starship.toml" "$HOME/.config/starship.toml"
    fi

    # ── 5. Wallpaper ──────────────────────────────────────────────────────────
    header "Setting up wallpaper"
    if [[ -f "$WALLPAPER_SRC" ]]; then
        mkdir -p "$HOME/Pictures/Wallpapers"
        cp -f "$WALLPAPER_SRC" "$WALLPAPER_DEST"
        success "Wallpaper copied to: $WALLPAPER_DEST"
    else
        warn "wallpaper.jpg not found in repo root — skipping."
    fi

    # ── 6. Set zsh as default shell ───────────────────────────────────────────
    header "Shell setup"
    if [[ "$SHELL" != "$(command -v zsh)" ]]; then
        info "Setting zsh as default shell..."
        chsh -s "$(command -v zsh)" || warn "Could not change shell automatically — run: chsh -s \$(which zsh)"
    else
        success "zsh is already the default shell."
    fi

    # ── done ──────────────────────────────────────────────────────────────────
    echo ""
    success "Installation complete!"
    echo -e "${YELLOW}  ⚠  Read hyprland/README.md before launching Hyprland.${NC}"
    echo -e "${YELLOW}  ⚠  monitors.lua, binds.lua, and autostart.lua are tuned for the author's machine.${NC}"
    echo -e "  Reboot or log out and select Hyprland from your display manager."
}

# ── remove / restore ──────────────────────────────────────────────────────────
do_remove() {
    header "rice-configs removal / backup restore"
    check_arch

    # Find most recent backup
    local latest_backup
    latest_backup="$(ls -dt "$HOME"/.config-backup-* 2>/dev/null | head -1 || true)"

    local installed_links=(
        "$HYPR_DEST"
        "$HOME/.config/waybar"
        "$HOME/.config/rofi"
        "$HOME/.config/foot"
        "$HOME/.config/fastfetch"
        "$HOME/.config/gtk-3.0"
        "$HOME/.config/gtk-4.0"
        "$HOME/.config/wlogout"
        "$HOME/.config/starship.toml"
        "$HOME/.zshrc"
    )

    header "Removing symlinks"
    for link in "${installed_links[@]}"; do
        if [[ -L "$link" ]]; then
            rm -f "$link"
            success "Removed symlink: $link"
        elif [[ -e "$link" ]]; then
            warn "Not a symlink (skipping): $link"
        fi
    done

    if [[ -n "$latest_backup" ]]; then
        header "Restoring from backup: $latest_backup"

        local items=(
            "hypr:.config/hypr"
            "waybar:.config/waybar"
            "rofi:.config/rofi"
            "foot:.config/foot"
            "fastfetch:.config/fastfetch"
            "gtk-3.0:.config/gtk-3.0"
            "gtk-4.0:.config/gtk-4.0"
            "wlogout:.config/wlogout"
            "starship.toml:.config/starship.toml"
            ".zshrc:.zshrc"
        )

        for entry in "${items[@]}"; do
            local backup_name="${entry%%:*}"
            local restore_path="${entry##*:}"
            local backup_item="$latest_backup/$restore_path"
            local restore_dest="$HOME/$restore_path"

            if [[ -e "$backup_item" ]]; then
                mkdir -p "$(dirname "$restore_dest")"
                cp -a "$backup_item" "$restore_dest"
                success "Restored: $restore_dest"
            fi
        done
    else
        warn "No backup directory found (~/.config-backup-*). Nothing restored."
    fi

    echo ""
    success "Removal complete. Your old configs have been restored (if a backup existed)."
}

# ── entrypoint ────────────────────────────────────────────────────────────────
MODE="${1:-install}"

case "$MODE" in
    install) do_install ;;
    remove)  do_remove  ;;
    *)
        error "Unknown mode: '$MODE'"
        echo "Usage: $0 [install|remove]"
        exit 1
        ;;
esac

