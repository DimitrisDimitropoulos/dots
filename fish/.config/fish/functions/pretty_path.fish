function pretty_path --description 'Print the current directory for the prompt'
    set_color normal
    set_color -i yellow
    echo (prompt_pwd -d 0)
end
