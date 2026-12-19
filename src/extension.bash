# extension.bash
#
# Functions used by dotfiles extensions.

load utils


# Check if dotfiles version is compatible
extension.is_compatible() {
    utils.version_compare "$DOTFILES_VERSION" -ge "${1:-$DOTFILES_VERSION_DEP}"
}
