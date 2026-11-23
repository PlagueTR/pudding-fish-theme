# icons need a Nerd Font: off on the Linux text console (Ctrl+Alt+F*)
function __eza_icons
    if test "$TERM" = linux
        echo --icons=never
    else
        echo --icons=auto
    end
end
