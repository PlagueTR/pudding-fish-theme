# Give Konsole a profile with the Nerd Font (needed for the prompt's arrows and icons)
# and make it the default. Opens your login shell, as Konsole's own default does.
function pudding-konsole --description 'Konsole profile with the Nerd Font'
    set -l font (fc-list : family 2>/dev/null | string match -r '^AtkynsonMono Nerd Font Mono(?=,|$)' | head -1)
    if not set -q font[1]
        # any other Nerd Font Mono will do
        set font (fc-list : family 2>/dev/null | string split , | string match -r '.* Nerd Font Mono$' | sort -u | head -1)
    end
    if not set -q font[1]
        echo "pudding-konsole: no Nerd Font Mono found. Run pudding-deps or install one." >&2
        return 1
    end
    set -l size 10
    set -q argv[1]; and set size $argv[1]
    set -l dir ~/.local/share/konsole
    mkdir -p $dir
    if test -e $dir/Pudding.profile
        cp $dir/Pudding.profile $dir/Pudding.profile.bak
    end
    printf '%s\n' '[Appearance]' "Font=$font,$size,-1,5,400,0,0,0,0,0,0,0,0,0,0,1" '' \
        '[General]' 'Name=Pudding' 'Parent=FALLBACK/' >$dir/Pudding.profile
    if type -q kwriteconfig6
        kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile Pudding.profile
    else
        kwriteconfig5 --file konsolerc --group "Desktop Entry" --key DefaultProfile Pudding.profile
    end
    echo "Konsole now defaults to the 'Pudding' profile ($font, size $size). Open a new window to see it."
end
