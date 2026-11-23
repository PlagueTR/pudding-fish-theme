# from CachyOS fish config
function update --wraps pacman --description 're-rank mirrors, then full upgrade'
    sudo systemctl start reflector.service && sudo pacman -Syu $argv
end
