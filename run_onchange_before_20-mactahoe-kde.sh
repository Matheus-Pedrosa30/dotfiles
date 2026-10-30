#!/usr/bin/env bash
# Tema MacTahoe-kde (cores, Plasma style, Kvantum, Aurorae, look-and-feel).
# Mudar o commit abaixo reinstala o tema no próximo `chezmoi apply`.
set -euo pipefail

rev=cbf6a1f71b591d143184855d62f6272ce533e7c3
dir="${XDG_CACHE_HOME:-$HOME/.cache}/chezmoi-themes/MacTahoe-kde"

mkdir -p "$dir"
if [[ ! -d "$dir/.git" ]]; then
    git -C "$dir" init --quiet
    git -C "$dir" remote add origin https://github.com/vinceliuice/MacTahoe-kde.git
fi
git -C "$dir" fetch --quiet --depth 1 origin "$rev"
git -C "$dir" checkout --quiet --force FETCH_HEAD

"$dir/install.sh"
