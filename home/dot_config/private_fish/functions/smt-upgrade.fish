function smt-upgrade --wraps topgrade
    # until topgrade supports step specific "assume yes" flags
    # see https://github.com/topgrade-rs/topgrade/issues/2088
    set -x HOMEBREW_NO_ASK 1
    set -x HOMEBREW_NO_UPGRADE_QUIT_CASKS 1

    # try to avoid pausing on sudo requests
    sudo -v

    if ! topgrade $argv
        echo "status: $status"
        # ignore the error in sponge
        return 127
        fi
    end
end
