function ll
    if command -q eza
        eza -laho --sort=modified --no-filesize --no-user --color-scale --no-git --time-style iso --color=always $argv
    else
        ls -lt $argv
    end
end
