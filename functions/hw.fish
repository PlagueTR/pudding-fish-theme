# from CachyOS fish config
function hw --wraps hwinfo --description 'alias hw hwinfo --short'
    hwinfo --short $argv
end
