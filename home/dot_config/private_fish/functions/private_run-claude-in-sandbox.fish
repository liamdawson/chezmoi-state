function run-claude-in-sandbox
    set -l session_name "claude-"(basename (realpath .))"-"(date +%s)

    nono run \
        --profile work-claude-code \
        --detached \
        --rollback \
        --allow-cwd \
        --name "$session_name" \
        -- claude $argv
    and nono attach "$session_name"
end

complete -c run-claude-in-sandbox -w claude
