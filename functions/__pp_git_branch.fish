# Current git branch (or short commit when detached), found by reading .git/HEAD
# directly: no git process, so it costs almost nothing per prompt.
function __pp_git_branch
    set -l d $PWD
    while true
        if test -e $d/.git
            set -l g $d/.git
            if test -f $g   # worktree/submodule: ".git" file pointing elsewhere
                read -l line <$g
                set g (string replace 'gitdir: ' '' -- $line)
                string match -q '/*' -- $g; or set g $d/$g
            end
            read -l head <$g/HEAD; or return 1
            if string match -q 'ref: refs/heads/*' -- $head
                string replace 'ref: refs/heads/' '' -- $head
            else
                string sub -l 7 -- $head
            end
            return 0
        end
        test "$d" = /; and return 1
        set d (path dirname -- $d)
    end
end
