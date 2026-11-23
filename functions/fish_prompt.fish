# Pudding powerline prompt (system-wide, shared by every user incl. root), two lines
# framed on both sides:
#   ╭─[tty][user][host][path]                   [git branch][✔ / ✘ code][time]─╮
#   ╰─❯                                                                      ─╯
# The left blocks never change. The branch block shows only inside git repos.
# Root uses pink-red (197) where users get orange (208), and # instead of ❯.
# The Linux text console (Ctrl+Alt+F*) can't draw arrows or rounded corners, so it
# gets the same layout in plain text with +- borders.
function fish_prompt
    set -l st $status
    if not set -q __prompt_tty
        set -l t (tty 2>/dev/null); or set t tty
        set -g __prompt_tty (path basename -- $t)   # same as bash \l
        if fish_is_root_user
            set -g __prompt_accent 197; set -g __prompt_accent_fg 97; set -g __prompt_char '#'
        else
            set -g __prompt_accent 208; set -g __prompt_accent_fg 30; set -g __prompt_char '❯'
        end
    end
    set -l cwd (string replace -r '^'(string escape --style=regex -- $HOME)'(?=/|$)' '~' -- $PWD)
    set -l branch (__pp_git_branch)
    set -l now (date +%H:%M:%S)
    set -l acc "48;5;$__prompt_accent"
    set -l accf "38;5;$__prompt_accent"
    set -l bc '\e[38;5;245m'   # border color (gray)

    if test "$TERM" = linux
        # plain text version for the console
        set -l c '$'; fish_is_root_user; and set c '#'
        set -l tl '+-'; set -l tr '-+'
        set -l left (printf '\e[96mtty%s<\e[%sm%s\e[0m@\e[92m%s\e[96m>\e[97m%s\e[0m' \
            $__prompt_tty $accf $USER $hostname $cwd)
        set -l right
        set -q branch[1]; and set -a right (printf '\e[92m(%s)\e[0m ' $branch)
        if test $st = 0
            set -a right (printf '\e[92mok\e[0m ')
        else
            set -a right (printf '\e[91merr %s\e[0m ' $st)
        end
        set -a right (printf '\e[37m%s\e[0m' $now)
        set right (string join '' $right)
        __pp_line1 $bc $tl $left $right $tr
        printf "$bc%s\e[0m\e[%sm%s\e[0m " $tl $accf $c
        return
    end

    set -l ar    # powerline arrows (Nerd Font)
    set -l al 

    # line 1, left: [tty][user][host][path]
    set -l left (begin
        printf '\e[48;5;135;30m tty%s \e[38;5;135;%sm%s' $__prompt_tty $acc $ar
        printf '\e[%s;%sm %s \e[%s;102m%s' $acc $__prompt_accent_fg $USER $accf $ar
        printf '\e[102;30m %s \e[92;107m%s' $hostname $ar
        printf '\e[107;30m %s \e[0;97m%s\e[0m' $cwd $ar
    end | string collect)

    # line 1, right: [branch][✔ / ✘ code][time]
    set -l prev 49
    set -l right
    if set -q branch[1]
        set -a right (printf '\e[38;5;71;%sm%s\e[48;5;71;30m %s %s ' $prev $al  $branch)
        set prev '48;5;71'
    end
    if test $st = 0
        set -a right (printf '\e[38;5;71;%sm%s\e[48;5;71;30m ✔ ' $prev $al)
        set prev '48;5;71'
    else
        set -a right (printf '\e[38;5;160;%sm%s\e[48;5;160;97m ✘ %s ' $prev $al $st)
        set prev '48;5;160'
    end
    set -a right (printf '\e[38;5;250;%sm%s\e[48;5;250;30m %s \e[0m' $prev $al $now)
    set right (string join '' $right)

    __pp_line1 $bc '╭─' $left $right '─╮'
    # line 2 (its right border ─╯ comes from fish_right_prompt)
    printf "$bc╰─\e[0m\e[%sm%s\e[0m " $accf $__prompt_char
end

# Print line 1: left border, left part, padding, right part, right border.
# If the window is too narrow, the right part (and right border) is left out.
function __pp_line1 --argument-names bc lb left right rb
    set -l used (math (string length --visible -- $lb$left$right$rb) + 1)
    set -l gap (math $COLUMNS - $used)
    if test $gap -ge 1
        printf "$bc%s\e[0m%s%s%s$bc%s\e[0m\n" $lb $left (string repeat -n $gap ' ') $right $rb
    else
        printf "$bc%s\e[0m%s\n" $lb $left
    end
end
