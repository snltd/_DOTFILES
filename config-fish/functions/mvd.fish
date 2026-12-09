function mvd --description 'Rename a file to <current-dir-name>.<suffix>'
    if test (count $argv) -lt 1 -o (count $argv) -gt 2
        echo "mvd usage: mvd <file-to-rename> [suffix]" >&2
        return 1
    end

    set -l src $argv[1]

    if not test -e $src
        echo "mvd: $src: no such file" >&2
        return 1
    end

    set -l ext (path extension -- $src)
    if set -q argv[2]
        set ext .$argv[2]
    end

    set -l dest (path basename $PWD)"$ext"

    echo "$src -> $dest"
    mv -i -- $src $dest
end
