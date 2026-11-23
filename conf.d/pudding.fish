# pudding-fish-theme: shell settings (interactive shells only).
# The prompt and shortcuts are autoloaded functions in functions/: they cost nothing
# at startup and load the first time they're used.

# Shown once by Fisher right after `fisher install` (the event is named after this file)
function _pudding_fish_theme_install --on-event pudding_install
    echo "pudding-fish-theme installed. Optional next steps:"
    echo "  pudding-deps      install the tools it uses (eza, bat, fzf, zoxide, ...) and the Nerd Font"
    echo "  pudding-plugins   install the companion Fisher plugins (fzf.fish, autopair, ...)"
    echo "  pudding-konsole   make Konsole use the Nerd Font"
    echo "  pudding-system    use the same prompt for root and other users (sudo)"
end

status is-interactive; or exit

# no welcome message
set -g fish_greeting

# man pages through bat (only if bat is installed)
if type -q bat
    set -gx MANROFFOPT -c
    set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
end

# !! -> previous command, !$ -> its last argument (expand on Space/Enter)
abbr -a !! --position anywhere --function __last_history_item
abbr -a '!$' --position anywhere --function __last_history_arg

# .. to ......: go up 1 to 5 folders. Defined here because Fisher skips files whose
# names start with a dot, so these can't live in functions/.
function .. --description 'cd up 1'
    cd ..
end
function ... --description 'cd up 2'
    cd ../..
end
function .... --description 'cd up 3'
    cd ../../..
end
function ..... --description 'cd up 4'
    cd ../../../..
end
function ...... --description 'cd up 5'
    cd ../../../../..
end
