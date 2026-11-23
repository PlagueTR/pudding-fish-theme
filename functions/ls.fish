# from CachyOS fish config
function ls --wraps eza --description 'long listing incl. hidden (eza)'
    if not type -q eza   # fall back to plain ls without eza
        command ls --color=auto $argv
        return
    end
    eza -al --color=auto --group-directories-first (__eza_icons) $argv
end
