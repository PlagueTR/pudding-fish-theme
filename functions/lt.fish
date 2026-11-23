# from CachyOS fish config
function lt --wraps eza --description 'tree (eza)'
    if not type -q eza   # fall back to plain ls without eza
        command ls --color=auto $argv
        return
    end
    eza -aT --color=auto --group-directories-first (__eza_icons) $argv
end
