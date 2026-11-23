# fzf.fish key bindings (loaded after fzf.fish's own conf.d file):
#   Ctrl+Alt+F files   Ctrl+Alt+L git log   Ctrl+Alt+S git status
#   Ctrl+R history     Ctrl+Alt+P processes Ctrl+Alt+V variables
# Variables moved off Ctrl+V so Ctrl+V keeps pasting. Needs PatrickF1/fzf.fish.
status is-interactive; or exit
functions -q fzf_configure_bindings; or exit
fzf_configure_bindings --variables=ctrl-alt-v

# Folder previews with eza (colors, icons, folders first); file previews stay bat.
# No icons on the Linux text console, which can't draw them.
if type -q eza
    if test "$TERM" = linux
        set -g fzf_preview_dir_cmd eza --all --color=always --group-directories-first --icons=never
    else
        set -g fzf_preview_dir_cmd eza --all --color=always --group-directories-first --icons=always
    end
end
