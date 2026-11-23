# Pudding powerline: right border of line 2 (trailing space lines it up with line 1,
# which leaves the last column free). fish hides it automatically when the
# command you type gets long enough to reach it.
function fish_right_prompt
    if test "$TERM" = linux
        printf '\e[38;5;245m-+\e[0m '
    else
        printf '\e[38;5;245m─╯\e[0m '
    end
end
