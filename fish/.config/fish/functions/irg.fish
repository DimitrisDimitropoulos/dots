function irg --description 'Fuzzy-search file contents with ripgrep and open in $EDITOR'
    set -l rg_prefix "rg --column --line-number --no-heading --color=always --smart-case -- "
    set -l initial_query (string join ' ' -- $argv)

    fzf --ansi --disabled --query "$initial_query" \
        --bind "start:reload:$rg_prefix {q}" \
        --bind "change:reload:sleep 0.1; $rg_prefix {q} || true" \
        --delimiter : \
        --preview 'bat --color=always {1} --highlight-line {2}' \
        --bind "enter:become($EDITOR {1} +{2})"
end
