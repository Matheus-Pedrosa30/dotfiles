source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

# ~/.config/fish/config.fish

# inicializa o starship
if status is-interactive
    starship init fish | source
end

# Sobrescreve o fish_greeting padrão do CachyOS
function fish_greeting
    set -l pokemonPool \
        "mimikyu -s" \
        "dedenne" \
        "sylveon" \
        "togepi -s" \
        "mew" \
        "ditto" \
        "gastly" \
        "haunter" \
        "gengar" \
        "gengar -m" \
        "umbreon -s" \
        "charmander" \
        "charizard -s" \
        "charizard --mega-x" \
        "growlithe" \
        "arcanine" \
        "larvitar" \
        "tyranitar" \
        "gible" \
        "garchomp" \
        "beldum" \
        "metagross" \
        "riolu" \
        "lucario" \
        "lucario -m" \
        "rayquaza -s" \
        "hoopa" \
        "giratina"

    if type -q pokeget; and type -q fastfetch
        set -l idx (random 1 (count $pokemonPool))
        set -l pokemonEscolhido $pokemonPool[$idx]
        set -l args (string split " " -- $pokemonEscolhido)

        pokeget $args --hide-name | fastfetch --file-raw -
    else if type -q fastfetch
        fastfetch
    end
end

# Função duda pra ter foto do meu amor no terminal
function duda --description "Mostra uma foto aleatória da Duda no terminal"
    set -l pasta "$HOME/Imagens/duda"

    if not test -d "$pasta"
        echo ";( n tem pasta da duda em $pasta"
        return 1
    end

    set -l foto (find "$pasta" -type f \( \
        -iname "*.jpg" -o \
        -iname "*.jpeg" -o \
        -iname "*.png" -o \
        -iname "*.heic" -o \
        -iname "*.webp" \
    \) | shuf -n 1)

    if test -z "$foto"
        echo ";( n tem foto da duda em $pasta"
        return 1
    end

    if not type -q kitten
        echo "kitten não encontrado. Esse comando precisa do kitty."
        return 1
    end

    if not type -q magick
        echo "magick não encontrado. Instale imagemagick."
        return 1
    end

    set -l size (kitten icat --print-window-size)
    set -l parts (string split x -- $size)
    set -l px_h $parts[2]
    set -l target_h (math "floor($px_h / 3)")

    set -l tmp (mktemp /tmp/duda_XXXXXX.jpg)

    magick "$foto" -resize "x$target_h" "$tmp"
    kitten icat --align left "$tmp"

    rm "$tmp"
end

function dudu
    duda
end


# Added by Antigravity CLI installer
fish_add_path -g $HOME/.local/bin

fish_add_path /home/matheusp/.spicetify
