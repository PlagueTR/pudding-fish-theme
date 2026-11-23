# from CachyOS fish config
function wget --wraps wget --description 'wget, resuming partial downloads'
    command wget -c $argv
end
