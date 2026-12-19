# registry.bash
#
# Interface to dotfiles package manager index. Uses github under the covers.

load github
load msg

# Search registry for dotfiles packages.
registry.search() {
    github.search $1 | github.format_json
}

# List dotfiles packages in registry.
registry.available() {
    github.list_repos | github.format_json
}

# Publish packge to repository.
registry.publish() {
    msg.print "TODO"
}
