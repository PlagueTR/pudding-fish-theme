# re-rank pacman mirrors with reflector
# Only HTTPS mirrors that are 100% synced and in step with the master are
# considered. Each candidate is then actually downloaded from; any mirror that
# fails that test (unreachable, timeout, TLS/IPv6 error) is dropped instead of
# being appended at the bottom of the list. The live mirrorlist is only
# replaced if usable servers remain (previous one kept as mirrorlist.bak).
# Extra arguments are passed to reflector, e.g. `mirror --country Turkey,Germany`.
function mirror --description 're-rank pacman mirrors (HTTPS, fully synced, tested)'
    set -l tmp (mktemp)
    set -l log (mktemp)
    echo "Ranking mirrors, this takes about a minute..."
    reflector \
        --protocol https \
        --completion-percent 100 \
        --delay 1 \
        --age 6 \
        --latest 40 \
        --fastest 15 \
        --sort rate \
        --threads 4 \
        --connection-timeout 5 \
        --download-timeout 10 \
        --save $tmp $argv 2>$log
    set -l st $status

    # hosts reflector could not download from
    set -l failed (string match -rg 'failed to rate .*?\((https://[^/]+)/' <$log)
    rm -f $log
    if test $st -ne 0
        echo "reflector failed, mirrorlist left unchanged" >&2
        rm -f $tmp
        return 1
    end

    set -l lines
    for line in (cat $tmp)
        set -l host (string match -rg '^Server = (https://[^/]+)/' -- $line)
        if test -n "$host"; and contains -- $host $failed
            continue
        end
        set -a lines $line
    end

    if not string match -q 'Server = https://*' -- $lines
        echo "no usable mirrors found, mirrorlist left unchanged" >&2
        rm -f $tmp
        return 1
    end

    printf '%s\n' $lines >$tmp
    sudo cp /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist.bak
    and sudo install -m 644 $tmp /etc/pacman.d/mirrorlist
    set st $status
    rm -f $tmp
    test $st -eq 0; and string match 'Server*' -- $lines
    test (count $failed) -gt 0; and echo "skipped "(count $failed)" unreachable/slow mirror(s)"
    return $st
end
