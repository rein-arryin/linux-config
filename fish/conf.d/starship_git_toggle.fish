function __starship_toggle_config --on-event fish_prompt
    set -l dir $PWD
    while true
        if test -e "$dir/.git"
            set -gx STARSHIP_CONFIG "$HOME/.config/starship.toml"
            return
        end
        if test "$dir" = "/" -o -z "$dir"
            break
        end
        set dir (string replace -r '/[^/]+$' '' -- $dir)
        if test -z "$dir"
            set dir "/"
        end
    end
    set -gx STARSHIP_CONFIG "$HOME/.config/starship-nogit.toml"
end
