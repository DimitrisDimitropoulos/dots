# functions/bak.fish — timestamped backups
function bak --description 'Back up files with a timestamp suffix'
    set -l suffix (date +%Y-%m-%d_%H-%M-%S)
    for f in $argv
        cp -a -- $f "$f.$suffix.bak"
    end
end
