function get_branch --description 'Print the current git branch, with * when dirty'
    set -l branch (command git rev-parse --abbrev-ref HEAD 2>/dev/null)
    if test -z "$branch"
        set_color normal
        return
    end

    set -l dirty (command git status --porcelain --untracked-files=no 2>/dev/null)
    set_color grey
    if test -n "$dirty"
        echo "($branch*)"
    else
        echo "($branch)"
    end
    set_color normal
end
