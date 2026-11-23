# from CachyOS fish config
function jctl --wraps journalctl --description 'alias jctl journalctl -p 3 -xb'
    journalctl -p 3 -xb $argv
end
