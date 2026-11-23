# from CachyOS fish config
function ll --wraps eza --description 'long listing (eza)'
    if not type -q eza   # fall back to plain ls without eza
        command ls --color=auto $argv
        return
    end
    eza -l --color=auto --group-directories-first (__eza_icons) $argv
end
