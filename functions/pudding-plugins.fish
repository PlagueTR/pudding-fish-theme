# Install the Fisher plugins pudding-fish-theme is set up to work with.
function pudding-plugins --description 'Install the companion Fisher plugins'
    if not functions -q fisher
        echo "pudding-plugins: Fisher isn't installed (pacman -S fisher, or see github.com/jorgebucaran/fisher)" >&2
        return 1
    end
    # fzf.fish: Ctrl+R history, Ctrl+Alt+F files, ...   autopair: closes brackets/quotes
    # sponge: keeps failed commands out of history         replay: run bash, keep its env vars
    # forgit: interactive git with fzf                     abbreviation-tips: shortcut reminders
    fisher install PatrickF1/fzf.fish jorgebucaran/autopair.fish meaningful-ooo/sponge \
        jorgebucaran/replay.fish wfxr/forgit gazorby/fish-abbreviation-tips
end
