# Install the tools pudding-fish-theme uses (Arch Linux). Everything works without
# them, with fewer features. AUR packages need paru or yay.
function pudding-deps --description 'Install the tools pudding-fish-theme uses (Arch)'
    if not type -q pacman
        echo "pudding-deps: this installer is for Arch Linux (pacman). Install these yourself:" >&2
        echo "  eza bat fzf fd zoxide pkgfile tealdeer expac hwinfo reflector libnotify fisher + a Nerd Font" >&2
        return 1
    end
    set -l repo eza bat fzf fd zoxide pkgfile tealdeer expac hwinfo reflector libnotify fisher \
        otf-atkinsonhyperlegiblemono-nerd
    echo "From the official repos: $repo"
    sudo pacman -S --needed $repo; or return
    # pkgfile: "command not found -> install package X" hints
    sudo pkgfile -u; and sudo systemctl enable --now pkgfile-update.timer
    type -q tldr; and tldr --update

    # AUR: done (notify when long commands finish) + kdotool (its focus check on KDE Wayland)
    set -l aur fish-done kdotool
    set -l helper
    for h in paru yay
        type -q $h; and set helper $h; and break
    end
    if set -q helper[1]
        echo "From the AUR with $helper: $aur"
        command $helper -S --needed $aur
    else
        echo "Skipped AUR packages ($aur): install paru or yay first."
    end
end
