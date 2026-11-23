# from CachyOS fish config
function cleanup --description 'remove orphaned packages'
    set -l orphans (pacman -Qtdq); or begin; echo 'no orphans'; return 0; end
    sudo pacman -Rns $orphans
end
