# from CachyOS fish config
function untar --wraps tar --description 'alias untar tar -zxvf'
    tar -zxvf $argv
end
