# from CachyOS fish config
function update --wraps pacman --description 're-rank mirrors, then full upgrade'
    mirror && sudo pacman -Syu $argv
end
