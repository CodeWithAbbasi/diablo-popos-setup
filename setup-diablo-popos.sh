#!/usr/bin/env bash
set -euo pipefail

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log()  { echo -e "${GREEN}[+]${NC} $1"; }
warn() { echo -e "${YELLOW}[!]${NC} $1"; }

# ── System Update & Dependencies ──────────────────────────────────
log "Updating system..."
sudo apt update && sudo apt upgrade -y

log "Installing Wine, Vulkan, and gaming dependencies..."
sudo dpkg --add-architecture i386
sudo apt install -y \
    lutris wine64 wine32 \
    libasound2-plugins:i386 libpulse0:i386 libsdl2-2.0-0:i386 \
    libvulkan1 libvulkan1:i386 \
    mesa-vulkan-drivers mesa-vulkan-drivers:i386 \
    vulkan-tools gamemode \
    libgnutls30:i386 libldap-2.4-2:i386 libgpg-error0:i386 \
    libpulse0:i386 libasound2:i386 \
    libfreetype6:i386 libfontconfig1:i386

# ── DXVK 1.10-L ───────────────────────────────────────────────────
log "Setting up DXVK 1.10-L..."
DXVK_DIR="$HOME/.local/share/lutris/runtime/dxvk"
mkdir -p "$DXVK_DIR"

DXVK_URL="https://github.com/doitsujin/dxvk/releases/download/v1.10/dxvk-1.10.tar.gz"
if [ ! -d "$DXVK_DIR/dxvk-1.10" ]; then
    warn "Downloading DXVK 1.10-L..."
    tmpdir=$(mktemp -d)
    curl -L -o "$tmpdir/dxvk-1.10.tar.gz" "$DXVK_URL"
    tar xzf "$tmpdir/dxvk-1.10.tar.gz" -C "$DXVK_DIR"
    rm -rf "$tmpdir"
    log "DXVK 1.10-L installed."
else
    log "DXVK 1.10-L already present, skipping download."
fi

# ── NVAPI 0.5.3 ───────────────────────────────────────────────────
log "Setting up NVAPI 0.5.3..."
NVAPI_DIR="$HOME/.local/share/lutris/runtime/nvapi"
mkdir -p "$NVAPI_DIR"

NVAPI_URL="https://github.com/Sporif/dxvk-nvapi/releases/download/v0.5.3/dxvk-nvapi-v0.5.3.tar.gz"
if [ ! -d "$NVAPI_DIR/dxvk-nvapi-v0.5.3" ]; then
    warn "Downloading NVAPI 0.5.3..."
    tmpdir=$(mktemp -d)
    curl -L -o "$tmpdir/nvapi.tar.gz" "$NVAPI_URL"
    tar xzf "$tmpdir/nvapi.tar.gz" -C "$NVAPI_DIR"
    rm -rf "$tmpdir"
    log "NVAPI 0.5.3 installed."
else
    log "NVAPI 0.5.3 already present, skipping download."
fi

# ── DXVK Async Patch (optional, reduces stutter) ──────────────────
warn "DXVK Async is optional — reduces shader compilation stutter."
warn "You can enable it per-game in Lutris: right-click > Configure > Runner options > DXVK version = async"
warn "DXVK async: https://github.com/Sporif/dxvk-async/releases"

# ── Launch Lutris ─────────────────────────────────────────────────
log "All done. Launching Lutris..."
log "Steps after Lutris opens:"
log "  1. Click '+' > 'Install from a script' or search Battle.net"
log "  2. Install Battle.net launcher"
log "  3. Log in, install Diablo Immortal"
log "  4. Right-click Diablo Immortal > Configure > System options:"
log "     - Enable DXVK (set to 1.10-L)"
log "     - Set VKD3D to disabled (not needed for DX11 DX9 games)"
log "  5. Runner: Wine, set DXVK version to dxvk-1.10"
log "  6. Launch and play!"
echo ""
warn "If Battle.net fails to install via Lutris script, try:"
warn "  - Adding Wine manually in Lutris Preferences > Runners"
warn "  - Using lutris-fshack or lutris-GE as a custom Wine build"

lutris &
