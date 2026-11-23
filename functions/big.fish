# from CachyOS fish config
function big --description 'packages by size'
    expac -H M '%m\t%n' | sort -h | nl
end
