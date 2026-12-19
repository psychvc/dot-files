# init.bash
# shellcheck disable=SC2145,SC2148
# Setup initial globals and load function used to source other modules. This
# file must be sourced before any others.

# Utility to load other modules. Uses a tiny bit of black magic to ensure each
# module is only loaded once.
plug() {
    # Use indirect expansion to reference dynamic variable which flags this
    # module as loaded.
    local plug="$1"
    local module="${plug[@]%.bash}"

    # Only source modules once
    if [[ -z "${!plug}" ]]; then
        # Mark this module as loaded, prevent infinite recursion, ya know...
        eval "${plug[@]}=1"

        # Load extension specific sources if possible
        if [ -n "$DOTFILES" -a -f "$DOTFILES/bash.d/$1.bash" ]; then
            source "$DOTFILES/bash.d/$1.bash"
        else     
          source "$HOME/.bash.d/$1.bash"
        fi

    fi
}

# Load version info.
plug aliases


