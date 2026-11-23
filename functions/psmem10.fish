# from CachyOS fish config
function psmem10 --description 'top 10 processes by memory'
    ps auxf | sort -nr -k 4 | head -10
end
