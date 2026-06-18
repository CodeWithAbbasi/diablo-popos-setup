# Diablo Immortal — Pop!_OS Setup

One-shot script to get Diablo Immortal running on Pop!_OS via Lutris + Wine.

## What it does

- Installs Wine (64-bit + 32-bit), Vulkan drivers, gamemode
- Downloads and configures **DXVK 1.10-L** (DirectX → Vulkan translation)
- Downloads and configures **NVAPI 0.5.3** (NVIDIA-specific DXVK extension)
- Installs Lutris and launches it

## Usage

```bash
git clone https://github.com/CodeWithAbbasi/diablo-popos-setup.git
cd diablo-popos-setup
bash setup-diablo-popos.sh
```

## After the script

1. In Lutris, click **+** → search **Battle.net** → install
2. Log into Battle.net, install Diablo Immortal
3. Right-click Diablo Immortal → **Configure** → **Runner options**:
   - Enable DXVK → set version to `dxvk-1.10`
4. Launch and play

## Requirements

- Pop!_OS 24.04+ (NVIDIA or AMD GPU)
- NVIDIA drivers installed (Pop!_OS NVIDIA edition includes these)
- ~500MB free space for DXVK + NVAPI downloads

## Notes

- DXVK 1.10-L avoids the regression in DXVK 2.x that breaks some DX9 games
- NVAPI 0.5.3 is the last version compatible with DXVK 1.10
- For less shader stutter, try [DXVK Async](https://github.com/Sporif/dxvk-async) (set in Lutris per-game)
