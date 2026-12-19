#!/usr/bin/env fish

function load_env_file
    set -l env_file $argv[1]
    if test -f "$env_file"
        for line in (cat "$env_file")
            # Skip empty lines and comments
            if test -n "$line" -a (string sub -l 1 -- "$line") != "#"
                set -l parts (string split -m 1 "=" -- "$line")
                if test (count $parts) -eq 2
                    # Remove surrounding quotes and expand $HOME
                    set -l value (string trim -c '"' -- $parts[2])
                    set -l value (string replace '$HOME' $HOME -- $value)
                    set -gx $parts[1] $value
                end
            end
        end
    end
end


load_env_file "$DOROTHY/commands/setup-paths-commands"

