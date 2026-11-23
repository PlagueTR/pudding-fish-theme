# Wrapper for the AUR fish-done plugin (/etc/fish/conf.d/done.fish). Having the same
# file name here makes fish load this instead, and it loads the plugin itself.
# On KDE Wayland the plugin's xprop focus check only sees XWayland windows, so here:
#   - skip its xprop probe at startup (saves ~2.5 ms per shell)
#   - check focus with kdotool, and only after a command ran longer than the threshold
status is-interactive; or exit
test -r /etc/fish/conf.d/done.fish; or exit

set -g __done_min_cmd_duration 10000          # notify after 10 s
set -g __done_notification_urgency_level low

if test "$XDG_SESSION_TYPE" = wayland; and test "$XDG_CURRENT_DESKTOP" = KDE
    and type -q kdotool; and test -z "$SSH_CLIENT"
    # load the plugin without its xprop probe (it falls back to a dummy check)
    set -l saved_display $DISPLAY
    set -q DISPLAY; and set -e DISPLAY
    set -g __done_allow_nongraphical 1
    source /etc/fish/conf.d/done.fish
    set -e __done_allow_nongraphical
    test -n "$saved_display"; and set -gx DISPLAY $saved_display

    # runs before every command: do nothing, so normal commands pay no cost
    function __done_get_focused_window_id
    end

    # runs only after long commands: focused if the active window belongs to
    # the terminal this shell runs in (Konsole, etc.)
    function __done_is_process_window_focused
        set -l active (kdotool getactivewindow getwindowpid 2>/dev/null); or return 1
        set -l pid $fish_pid
        while test -n "$pid"; and test "$pid" -gt 1
            test "$pid" = "$active"; and return 0
            set pid (string trim -- (ps -o ppid= -p $pid))
        end
        return 1
    end
else
    source /etc/fish/conf.d/done.fish
end
