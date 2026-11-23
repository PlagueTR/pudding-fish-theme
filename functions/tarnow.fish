# from CachyOS fish config
function tarnow --wraps tar --description 'alias tarnow tar -acf'
    tar -acf $argv
end
