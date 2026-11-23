# Copy the prompt into /etc/fish/functions so root (sudo -s, su -s /usr/bin/fish) and
# every other user gets the same prompt: orange for users, pink-red for root.
function pudding-system --description 'Use the Pudding prompt for root and all users (sudo)'
    set -l files
    for f in fish_prompt fish_right_prompt fish_mode_prompt __pp_git_branch
        set -l path (functions --details $f)
        if not test -f "$path"
            echo "pudding-system: can't find $f.fish; is pudding-fish-theme installed?" >&2
            return 1
        end
        set -a files $path
    end
    echo "Installing the prompt into /etc/fish/functions:"
    sudo install -m644 $files /etc/fish/functions/; or return
    echo "Done. Root shells now use the same prompt (pink-red with #)."
end
