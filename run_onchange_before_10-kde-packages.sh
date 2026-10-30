#!/usr/bin/env bash
# Pacotes do rice KDE (MacTahoe). Só chama o paru se faltar algum.
set -euo pipefail

pkgs=(
    kvantum
    mactahoe-icon-theme-git
    plasma6-applets-panel-colorizer
    plasma6-applets-kurve
)

missing=()
for p in "${pkgs[@]}"; do
    pacman -Qq "$p" &>/dev/null || missing+=("$p")
done

[[ ${#missing[@]} -eq 0 ]] && exit 0
paru -S --needed "${missing[@]}"
