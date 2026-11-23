# from CachyOS fish config
function l. --description 'dotfiles only'
    if type -q eza
        eza -a | grep -e '^\.'
    else
        command ls -d .* --color=auto
    end
end
