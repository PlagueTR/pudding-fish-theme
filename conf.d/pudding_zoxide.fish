# zoxide: `z part-of-name` jumps to a folder you've used before, `zi` picks one with fzf.
# Its init script is cached and regenerated only when zoxide is updated, so shell
# startup doesn't have to run zoxide every time.
status is-interactive; or exit
type -q zoxide; or exit
set -l cache $__fish_cache_dir/zoxide-init.fish
set -q __fish_cache_dir; or set cache ~/.cache/fish/zoxide-init.fish
if not test -s $cache; or test (command -v zoxide) -nt $cache
    mkdir -p (path dirname $cache)
    zoxide init fish >$cache
end
source $cache
