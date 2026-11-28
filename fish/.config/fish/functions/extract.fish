# functions/extract.fish
function extract --description 'Extract an archive based on its extension'
    if test (count $argv) -ne 1
        echo "usage: extract ARCHIVE" >&2
        return 1
    end
    set -l file $argv[1]
    if not test -f $file
        echo "not a file: $file" >&2
        return 1
    end
    switch $file
        case '*.tar.bz2' '*.tbz2'
            tar --extract --bzip2 --file=$file
        case '*.tar.gz' '*.tgz'
            tar --extract --gzip --file=$file
        case '*.tar.xz' '*.txz'
            tar --extract --xz --file=$file
        case '*.tar.zst' '*.tzst'
            tar --extract --zstd --file=$file
        case '*.tar'
            tar --extract --file=$file
        case '*.zip'
            unzip -- $file
        case '*.7z'
            7z x -- $file
        case '*.rar'
            unrar x -- $file
        case '*.gz'
            gunzip -- $file
        case '*.bz2'
            bunzip2 -- $file
        case '*.xz'
            unxz -- $file
        case '*.zst'
            unzstd -- $file
        case '*'
            echo "don't know how to extract: $file" >&2
            return 1
    end
end
