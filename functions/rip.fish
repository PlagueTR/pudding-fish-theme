# from CachyOS fish config
function rip --description 'recently installed packages'
    expac --timefmt='%Y-%m-%d %T' '%l\t%n %v' | sort | tail -200 | nl
end
