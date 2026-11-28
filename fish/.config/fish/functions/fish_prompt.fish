function fish_prompt --description 'Write out the prompt'
    echo (date '+%T') (pretty_path) (get_branch)
    set_color -io magenta
    echo "λ:"
end
