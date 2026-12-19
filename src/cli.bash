# cli.bash
#
# Command line interface for dotfiles.

load dotfiles
load fs
load os
load path
load registry
load git
load msg

# prints usage for dotfiles
cli.usage() {
    cat <<-EOF
Usage: dotfiles <command>
  Options:
    -h, --help     show help
    -v, --version  show version

  Commands:

    # Informations
    info       show dotfiles info
    search     search package repository
    list       list installed packages
    status     show status of package(s)
    links      show symlinks installed by package(s)

    # Package manager
    install    install new package
    link       link package
    reinstall  re-install a package
    unlink     unlink package
    uninstall  uninstall package

    # Package editor
    new        create a new package
    edit       edit an installed package
    add        add new dotfile to package
    remove     remove a files form a package

    # Repository
    pull       git pull package(s)
    push       git push package(s)
    publish    publish package to repository

    # Maintenance
    broken     list any broken symlinks
    clean      rm broken symlinks

    # Utils
    strip      strip . from filenames
    init       source init code for your shell

EOF
}

# prints dotfiles version
cli.version() {
    local cwd="$(pwd)"
    cd "$DOTFILES_PATH"

    local sha1="$(git.sha1)"
    msg.print "\033[1mv$DOTFILES_VERSION\033[0m ($sha1)"

    cd "$cwd"
}

cli.info() {
    cli.version
    msg.print "  Home: $DOTFILES_HOME"
    msg.print "  User: $DOTFILES_USER"
    msg.print "  Init: $DOTFILES_INIT"
    msg.print "  Path: $DOTFILES_PATH"
    msg.print "  Config: $DOTFILES_CCONFIG"
    msg.print "  Packages: $DOTFILES_PACKAGES"
}

cli.load_config() {
    local config_paths=()

    if [ -n "$DOTFILES_CONFIG" ]; then
        config_paths+=("$DOTFILES_CONFIG")
    fi

    if [ -n "$XDG_CONFIG_HOME" ]; then
        config_paths+=("$XDG_CONFIG_HOME/dotfilesrc")
        config_paths+=("$XDG_CONFIG_HOME/dotfiles/dotfilessrc")
    fi

    config_paths+=("$HOME/.dotfilesrc")
    config_paths+=("$HOME/.dotfiles/dotfilesrc")

    DOTFILES_CCONFIG="$(fs.first_found "${config_paths[@]}")"
    if [ -n "$DOTFILES_CCONFIG" ]; then
        DOTFILES_CCONFIG="$(path.abs_path "$DOTFILES_CCONFIG")"
        source "$DOTFILES_CCONFIG"
    fi
}

# run dotfiles
cli.run() {
    cli.load_config

    case "$1" in
        api)
            dotfiles.api "${@:2}"
            ;;
        init)
            # Reserved
            ;;
        new)
            dotfiles.new $2
            ;;
        edit)
            dotfiles.edit $2
            ;;
        add)
            dotfiles.add "${@:2}"
            ;;
        remove|rm)
            dotfiles.remove "${@:2}"
            ;;
        install|in)
            dotfiles.install "${@:2}"
            ;;
        reinstall)
            dotfiles.reinstall "${@:2}"
            ;;
        uninstall|un)
            dotfiles.uninstall "${@:2}"
            ;;
        broken)
            dotfiles.broken $2
            ;;
        clean)
            dotfiles.clean $2
            ;;
        link)
            dotfiles.link $2
            ;;
        unlink)
	    dotfiles.unlink $2
            ;;
        links|symlinks)
	    dotfiles.links $2
            ;;
        installed|list|ls)
	    dotfiles.installed
            ;;
        status|st)
	    dotfiles.status $2
            ;;
        pull|update|up)
	    dotfiles.pull $2
            ;;
        push)
	    dotfiles.push $2
            ;;
        available)
            registry.available
            ;;
        publish)
            registry.publish $2
            ;;
        search)
            registry.search $2
            ;;
        strip)
            fs.strip_dot $2
            ;;
        help|--help|-h)
            cli.usage
            ;;
        version|--version|-v)
            cli.version
            ;;
        info)
            cli.info
            ;;
        *)
            if [ $# -gt 0 ]; then
                msg.print "dotfiles: invalid command -- $1"
            fi
            cli.usage
            return 1
            ;;
    esac
}
