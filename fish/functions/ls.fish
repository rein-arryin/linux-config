function ls --wraps=eza --description 'List contents of directory horizontally with icons using eza'
    # Keep standard ls when piped/redirected so scripts do not break
    if not isatty stdout
        command ls $argv
        return $status
    end

    if command -sq eza
        eza --icons=auto --group-directories-first --across --git $argv
    else
        command ls --color=auto -x $argv
    end
end
