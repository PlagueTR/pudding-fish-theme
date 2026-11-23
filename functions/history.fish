# `history` and `history search` show the date and time of each command
function history --wraps history --description 'history with timestamps'
    if test (count $argv) -eq 0; or test "$argv[1]" = search
        builtin history $argv --show-time='%F %T  '
    else
        builtin history $argv
    end
end
