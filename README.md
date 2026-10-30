# dotfiles-chezmoi

Dotfiles gerenciados com [chezmoi](https://www.chezmoi.io/). CachyOS / Arch.

## Bootstrap numa máquina nova

```sh
sudo pacman -S --needed chezmoi git paru fish kitty
chezmoi init --apply https://github.com/Matheus-Pedrosa30/dotfiles-chezmoi.git
```

O `init` pergunta o desktop da máquina (`kde`, `hyprland` ou `none`) e guarda em
`~/.config/chezmoi/chezmoi.toml`. O que é específico de um desktop só é aplicado
nele (ver `.chezmoiignore`). Para trocar depois: edite esse arquivo e rode
`chezmoi apply`.

## O que tem aqui

| Parte | Arquivos |
|---|---|
| fish | `config.fish` (starship, greeting, PATH), `fish_plugins` |
| kitty | `kitty.conf` (transparência 0.85 + blur) |
| KDE (MacTahoe) | `kdeglobals`, `kwinrc`, painéis/widgets, atalhos, Kvantum, plasmoids macoswidgets |
| Geral | GTK settings, cursores McMojave, wallpaper, `environment.d` |

## Scripts

| Script | Quando roda | O que faz |
|---|---|---|
| `run_onchange_before_10-kde-packages` | só KDE, quando a lista muda | instala pacotes faltando via `paru` |
| `run_onchange_before_20-mactahoe-kde` | só KDE, quando o commit muda | baixa o MacTahoe-kde no commit fixado e roda o `install.sh` |
| `run_onchange_after_30-fisher` | quando `fish_plugins` muda | instala o fisher se faltar e roda `fisher update` |

## Dia a dia

```sh
chezmoi diff          # o que mudaria
chezmoi re-add        # puxar mudanças locais pro repo (não pega templates)
chezmoi cd && git add -A && git commit && git push
```

Painéis do Plasma ficam num template (`plasma-org.kde.plasma.desktop-appletsrc.tmpl`),
então o `re-add` pula ele. Depois de mexer nos painéis:

```sh
chezmoi add --template --force ~/.config/plasma-org.kde.plasma.desktop-appletsrc
sed -i "s|$HOME|{{ .chezmoi.homeDir }}|g" "$(chezmoi source-path ~/.config/plasma-org.kde.plasma.desktop-appletsrc)"
```

## Voltar ao KDE limpo

Existe um perfil do konsave com o estado anterior ao rice: `konsave -a default`
e depois sair e entrar de novo na sessão.
