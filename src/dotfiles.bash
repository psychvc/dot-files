# dotfiles.bash
#
# Core dotfiles interface.

load fs
load git
load pkg
load path
load utils
load log
load msg

# List all installed packages.
dotfiles.list_packages() {
    if ! fs.folder_empty "$DOTFILES_PACKAGES"; then
        fs.list_dirs "$DOTFILES_PACKAGES" | sort
    fi
}

# Run commands across all packages.
dotfiles.each() {
    # execute command for dotfiles first
    pkg.env_up "$DOTFILES_PATH"
    "$@"
    pkg.env_down

    # loop over packages, excecuting command
    for pkg in $(dotfiles.list_packages); do
        pkg.env_up "$pkg"
        "$@"
        pkg.env_down
    done
}

# Use the dotfiles API from outside dotfiles
dotfiles.api() {
    "$@"
}

# Installs new dotfiles package, using install hook if one exists. If no hook is
# defined, all files are symlinked into DOTFILES_HOME using `fs.link_files`.
dotfiles.install() {
    if [ $# -lt 1 ]; then
        log.fail "No package specified for install"
        exit 1
    fi

    for package in "$@"; do
        # split branch from package name (if possible)
        parts=($(pkg.split_name "$package"))
        PKG_RAW="${parts[0]}"
        PKG_BRANCH="${parts[1]}"

        if [ -e "$PKG_RAW" ]; then
            PKG_URL="$PKG_RAW"
            PKG_NAME="$(pkg.name_from_url "$PKG_URL")"
        else
            case "$PKG_RAW" in
                ssh://git)
                    # Set correct url by restoring first '@' coming from
                    # 'ssh://git@...'
                    PKG_URL="${parts[0]}@${parts[1]}"
                    PKG_NAME="$(pkg.name_from_url "$PKG_URL")"
                    # Set correct branch
                    PKG_BRANCH="${parts[2]}"
                ;;
                # 'ssh:*' still included because user could be handled in
                # ~/.ssh/config
                http:*|https:*|git:*|ssh:*)
                    PKG_URL="$PKG_RAW"
                    PKG_NAME="$(pkg.name_from_url "$PKG_URL")"
                ;;
                */*)
                    PKG_USER="$(pkg.user_from_shorthand "$PKG_RAW")"
                    PKG_NAME="$(pkg.name_from_shorthand "$PKG_RAW")"
                    PKG_URL="$DOTFILES_PROTO://github.com/$PKG_USER/${DOTFILES_PREFIX}$(pkg.name_stripped "$PKG_NAME")"
                ;;
                # Easy extension installation
                dotfiles-*)
                    PKG_NAME="$PKG_RAW"
                    PKG_URL="$DOTFILES_PROTO://github.com/dotfiles/$PKG_NAME"
                ;;
                *)
                    PKG_NAME="$PKG_RAW"
                    PKG_URL="$DOTFILES_PROTO://github.com/$DOTFILES_USER/${DOTFILES_PREFIX}$(pkg.name_stripped "$PKG_NAME")"
                ;;
            esac
        fi

        # strip prefix from name as a convenience
        PKG_NAME="$(pkg.name_stripped "$PKG_NAME")"
        PKG_PATH="$(pkg.path_from_name "$PKG_NAME")"

        if [ -z "$PKG_BRANCH" ]; then
            git.clone "$PKG_URL" "$PKG_PATH"
        else
            git.clone "$PKG_URL" "$PKG_PATH" --branch "$PKG_BRANCH"
        fi

        pkg.env_up "$PKG_PATH"

        # Check for dotfiles version dependency if defined
        if [ -n "$DOTFILES_VERSION_DEP" ] &&
            utils.version_compare "$DOTFILES_VERSION" -lt "$DOTFILES_VERSION_DEP"; then

            log.fail "Package $PKG_NAME needs at least Ellipsis version $DOTFILES_VERSION_DEP"
            rm -rf "$PKG_PATH"
            exit 1
        fi

        pkg.run_hook "install"
        if [ "$?" -ne 0 ]; then
            log.fail "Could not install package $PKG_NAME"
            rm -rf "$PKG_PATH"
            exit 1
        fi

        pkg.run_hook "link"
        pkg.env_down
    done
}

# Re-install a package
#
# Calls the reinstall hook
dotfiles.reinstall() {
    if [ $# -ne 1 ]; then
        log.fail "No package specified for re-install"
        exit 1
    fi

    for package in "$@"; do
        if [[ "$1" =~ ^[Ee]llipsis$ ]]; then
            log.fail "Can't reinstall dotfiles in this way"
            continue
        fi

        pkg.env_up "$package"

        if pkg.run git.has_untracked || pkg.run git.has_changes; then
            if ! utils.prompt "Uncommitted files or changes present, continue? [y/n]" "y"; then
                pkg.env_down
                continue
            fi
        fi

        pkg.run_hook "reinstall"

        pkg.env_down
    done
}

# Uninstall package, using uninstall hook if one exists. If no hook is
# defined, all symlinked files in DOTFILES_HOME are removed and package is rm -rf'd.
dotfiles.uninstall() {
    if [ $# -ne 1 ]; then
        log.fail "No package specified for uninstall"
        exit 1
    fi

    for package in "$@"; do
        pkg.env_up "$package"

        if pkg.run git.has_untracked || pkg.run git.has_changes; then
            if ! utils.prompt "Uncommitted files or changes present, continue? [y/n]" "y"; then
                pkg.env_down
                continue
            fi
        fi

        pkg.run_hook "unlink"
        pkg.run_hook "uninstall"
        rm -rf "$PKG_PATH"

        pkg.env_down
    done
}

# Re-link unlinked packages.
dotfiles.link() {
    if [ $# -ne 1 ]; then
        log.fail "No package specified to link"
        exit 1
    fi

    pkg.env_up "$1"
    pkg.run_hook "link"
    pkg.env_down
}

# Unlink package, using unlink hooks, using unlink hook if one exists. If no
# hook is defined, all symlinked files in DOTFILES_HOME are removed.
dotfiles.unlink() {
    if [ $# -ne 1 ]; then
        log.fail "No package specified to unlink"
        exit 1
    fi

    pkg.env_up "$1"
    pkg.run_hook "unlink"
    pkg.env_down
}

# List installed packages.
dotfiles.installed() {
    if utils.cmd_exists column; then
        dotfiles.each pkg.run_hook "installed" | column -t -s $'\t'
    else
        dotfiles.each pkg.run_hook "installed"
    fi
}

# List(s) package git status.
dotfiles.status() {
    if [ $# -eq 1 ]; then
        pkg.env_up "$1"
        pkg.run_hook "status"
        pkg.env_down
    else
        dotfiles.each pkg.run_hook "status"
    fi
}

# Updates package(s) with git pull.
dotfiles.pull() {
    if [ $# -eq 1 ]; then
        if [[ "$1" =~ ^[Ee]llipsis$ ]]; then
            pkg.env_up "$DOTFILES_PATH"
        else
            pkg.env_up "$1"
        fi

        pkg.run_hook "pull"
        pkg.env_down
    else
        dotfiles.each pkg.run_hook "pull"
    fi
}

# Push updated package(s) with git push.
dotfiles.push() {
    if [ $# -eq 1 ]; then
        pkg.env_up "$1"
        pkg.run_hook "push"
        pkg.env_down
    else
        dotfiles.each pkg.run_hook "push"
    fi
}

# Scaffold a new package.
dotfiles.new() {
    # If no-argument is passed, use cwd as package path.
    if [ $# -eq 1 ]; then
        pkg.set_globals "$1"
    else
        pkg.set_globals "$(pwd)"
    fi

    # Create package dir if necessary.
    mkdir -p "$PKG_PATH"

    # If path is not empty, ensure they are serious.
    if ! $(fs.folder_empty "$PKG_PATH"); then
        utils.prompt "destination is not empty, continue? [y/n]" "y" || exit 1
    fi

    # Template variables.
    local _PKG_PATH='$PKG_PATH'
    local _PROMPT='$'
    local _FENCE=\`\`\`

    # Generate dotfiles.sh for package.
    cat > "$PKG_PATH/dotfiles.sh" <<EOF
#!/usr/bin/env bash
#
# $DOTFILES_USER/$PKG_NAME dotfiles package

# The following hooks can be defined to customize behavior of your package:
# pkg.install() {
#     fs.link_files $_PKG_PATH
# }

# pkg.push() {
#     git.push
# }

# pkg.pull() {
#     git.pull
# }

# pkg.installed() {
#     git.status
# }
#
# pkg.status() {
#     git.diffstat
# }
EOF

    # Generate README.md for package.
    cat > "$PKG_PATH/README.md" <<EOF
# $DOTFILES_USER/$PKG_NAME
Just a bunch of dotfiles.

## Install
Clone and symlink or install with [dotfiles][dotfiles]:

$_FENCE
$_PROMPT dotfiles install $DOTFILES_USER/$PKG_NAME
$_FENCE

[dotfiles]: http://dotfiles.sh
EOF

    cd "$PKG_PATH"
    git init
    git add README.md dotfiles.sh
    git commit -m "Initial commit"
    msg.print "new package created at $(path.relative_to_home "$PKG_PATH")"
}

# Edit dotfiles.sh for package, or open dotfiles dir in $EDITOR.
dotfiles.edit() {
    if [ $# -eq 1 ]; then
        # Edit package's dotfiles.sh file.
        pkg.env_up "$1"
        "$EDITOR" "$PKG_PATH/dotfiles.sh"
    else
        # Open dotfiles dir in editor.
        "$EDITOR" "$DOTFILES_PATH"
    fi
}

# List all symlinks (slightly optimized over calling pkg.list_symlinks for each
# package.
dotfiles._list_symlink_mappings() {
    for file in $(fs.list_symlinks); do
        local link="$(readlink "$file")"
        if [[ "$link" == $DOTFILES_PACKAGES* ]]; then
            msg.print "$(path.relative_to_packages "$link") -> $(path.relative_to_home "$file")"
        fi
    done
}

# List all symlinks, or just symlinks for a given package
dotfiles.links() {
    if [ $# -eq 1 ]; then
        pkg.env_up "$1"
        pkg.run_hook "links"
        pkg.env_down
    else
        if utils.cmd_exists column; then
            dotfiles._list_symlink_mappings | sort | column -t
        else
            dotfiles._list_symlink_mappings | sort
        fi
    fi
}

dotfiles._list_broken_symlink_mappings() {
    for file in $(fs.list_broken_symlinks "$DOTFILES_HOME"); do
        msg.print "$(path.relative_to_packages $(readlink "$file")) -> $(path.relative_to_home "$file")"
    done
}

# List broken symlinks in DOTFILES_HOME
dotfiles.broken() {
    if utils.cmd_exists column; then
        dotfiles._list_broken_symlink_mappings | sort | column -t
    else
        dotfiles._list_broken_symlink_mappings | sort
    fi
}

# List broken symlinks in DOTFILES_HOME
dotfiles.clean() {
    for file in $(fs.list_broken_symlinks "$DOTFILES_HOME"); do
        rm "$file"
    done
}

# Add file to package
dotfiles.add() {
    if [ $# -lt 2 ]; then
        log.fail "Usage: dotfiles add <package> <(dot)file>"
        exit 1
    fi

    # Detect explicit additions
    if [ $# -eq 2 ]; then
        explicit_add=true
    fi

    for file in "${@:2}"; do
        # Ignore . and ..
        if [ "$file" == '.' -o "$file" == '..' ]; then
            continue
        fi

        # Important to get absolute path of each file as we'll be changing
        # directory when hook is run.
        local file="$(path.abs_path "$file")"
        local file_name="$(basename "$file")"

        # Ignore if file is dotfiles related
        if dotfiles.is_related "$file"; then
            # Can be ignored without message
            continue
        fi

        # Ignore useless files
        if [ -z "$explicit_add" ] && dotfiles.is_useless "$file"; then
            log.info "Ignored $file_name (marked useless)"
            continue
        fi

        # Warn about sensitive files
        if dotfiles.is_sensitive "$file"; then
            log.warn "Attention, $file_name might contain sensitive information!"
        fi

        pkg.env_up "$1"
        pkg.run_hook "add" "$file"
        pkg.env_down
    done
}

# Remove file from package
dotfiles.remove() {
    if [ $# -lt 2 ]; then
        log.fail "Usage: dotfiles remove <package> <(dot)file>"
        exit 1
    fi

    for file in "${@:2}"; do
        # Ignore . and ..
        if [ "$file" == '.' -o "$file" == '..' ]; then
            continue
        fi

        # Important to get absolute path of each file as we'll be changing
        # directory when hook is run.
        local file="$(path.abs_path "$file")"
        local file_name="$(basename "$file")"

        pkg.env_up "$1"
        pkg.run_hook "remove" "$file"
        pkg.env_down
    done
}

# Check if a file is related to dotfiles
dotfiles.is_related() {
    local file="$1"

    # If link, check destination
    if [ -L "$file" ]; then
        file="$(readlink "$file")"
    fi

    case $file in
        $DOTFILES_PATH|$DOTFILES_PACKAGES/*)
            # File is dotfiles related
            return 0
            ;;
        *)
            # File is ok for this test
            return 1
            ;;
    esac
}

# Check if a file is useless
dotfiles.is_useless() {
    local file="$1"

    case $file in
        $DOTFILES_HOME/.cache|$DOTFILES_HOME/.zcompdump|$DOTFILES_HOME/.ecryptfs \
        |$DOTFILES_HOME/.Private|$DOTFILES_HOME/*.bak)
            # Matched files are labled "useless"
            return 0
            ;;
        *)
            # File is ok for this test
            return 1
        ;;
    esac
}

#Check if file is in the list of possibly sensitive files
dotfiles.is_sensitive() {
    local file="$1"

    case $file in
        $DOTFILES_HOME/.ssh|$DOTFILES_HOME/.gitconfig|$DOTFILES_HOME/.gemrc \
        |$DOTFILES_HOME/.npmrc|$DOTFILES_HOME/.pypirc|$DOTFILES_HOME/.pgpass \
        |$DOTFILES_HOME/.floorc|$DOTFILES_HOME/.gist|$DOTFILES_HOME/.netrc \
        |$DOTFILES_HOME/.git-credential-cache|*history*)
            # Matched files are labled "sensitive"
            return 0
        ;;
        *)
            # File is ok for this test
            return 1
        ;;
    esac
}
