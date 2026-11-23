# from CachyOS fish config
function gitpkg --description 'number of -git packages'
    pacman -Q | grep -i "\-git" | wc -l
end
