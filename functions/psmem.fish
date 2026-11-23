# from CachyOS fish config
function psmem --description 'alias psmem ps auxf | sort -nr -k 4'
    ps auxf | sort -nr -k 4
end
