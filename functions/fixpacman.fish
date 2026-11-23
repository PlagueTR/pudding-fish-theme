# from CachyOS fish config
function fixpacman --description 'alias fixpacman sudo rm /var/lib/pacman/db.lck'
    sudo rm /var/lib/pacman/db.lck
end
