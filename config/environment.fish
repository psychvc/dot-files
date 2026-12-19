#################################################################
# NOTE: set XDG
#############################################################
set XDG_CONFIG_HOME "$HOME/.config" 
set XDG_CACHE_HOME "$HOME/.cache" 
set XDG_PREFIX "$HOME/.local"
set XDG_BIN_HOME "$XDG_PREFIX/bin" 
set XDG_DATA_HOME "$XDG_PREFIX/share" 
set XDG_STATE_HOME "$XDG_PREFIX/state" 

set XDG_DESKTOP_DIR ~/Desktop
set XDG_DOCUMENTS_DIR ~/Documents
set XDG_DOWNLOAD_DIR ~/Downloads
set XDG_MUSIC_DIR ~/Music
set XDG_PICTURES_DIR ~/Pictures
set XDG_VIDEOS_DIR ~/Videos


#################################################################
# NOTE: Editors
#############################################################

# set VISUAL 'code' # what is this?


set PAGER 'less' # alt. `most`

#################################################################
# NOTE: Language
#############################################################

set TZ "America/New_York"
set LANG "en_US.UTF-8"
set LANGUAGE "en"
set LC_ALL "en_US.UTF-8"

set GHOSTTY_RESOURCES_DIR "/Applications/Ghostty.app/Contents/Resources"
set NVM_DIR "$HOME/.nvm"
set HOMEBREW_RUBY_VERSION "4.0"
set PREFER_set XDG "yes"
set CABAL_CONFIG "$XDG_CONFIG_HOME"/cabal/config
set CABAL_DIR "$XDG_CACHE_HOME"/cabal
set CARGO_HOME "$XDG_DATA_HOME:-$HOME/.local/share}/cargo"
set GEM_HOME "$XDG_DATA_HOME:-$HOME/.local/share}/gem"
set GEM_SPEC_CACHE "$XDG_CACHE_HOME/gem"
set GNUPGHOME "$XDG_DATA_HOME:-$HOME/.local/share}/gnupg"
set GOPATH "$XDG_DATA_HOME:-$HOME/.local/share}/go"
set HISTFILE "$XDG_DATA_HOME:-$HOME/.local/share}/history"
set INPUTRC "$XDG_CONFIG_HOME:-$HOME/.config}/readline/inputrc"
set IRBRC "$XDG_CONFIG_HOME:-$HOME/.config}/irb/irbrc"
set LESSHISTFILE "-"
set NVM_DIR "$XDG_DATA_HOME"/nvm
set PASSWORD_STORE_DIR "$XDG_DATA_HOME:-$HOME/.local/share}/password-store"
set OCTAVE_HISTFILE "$XDG_CACHE_HOME:-$HOME/.cache}/octave-hsts"
set PYENV_ROOT "$XDG_DATA_HOME:-$HOME/.local/share}/pyenv"
set STACK_ROOT "$XDG_DATA_HOME"/stack
set TMUX_TMPDIR "$XDG_RUNTIME_DIR"
set WGETRC "$XDG_CONFIG_HOME:-$HOME/.config}/wget/wgetrc"
set ZDOTDIR "$XDG_CONFIG_HOME:-$HOME/.config}/zsh"
set FZF_DEFAULT_OPTS "--layout reverse --height 40%"
set BREW_CORE "$BREW_PREFIX/Library/Taps/homebrew/homebrew-core"
set DOROTHY_ENVIRONMENT "yes"
# set DOCKER_HOST "unix:///var/folders/sb/rh1jgp6103s2n4476nvjr8wh0000gq/T/podman/podman-machine-default-api.sock"
# set DOCKER_HOST "unix:///var/run/docker.sock"
#set DOCKER_HOST "unix:///Users/brewadmin/.local/share/containers/podman/machine/podman.sock"

set KEYCHAIN_SERVICE "macos-askpass-sudo"
set USER "_brewadmin"

set password (security find-generic-password -a "$USER" -s "macos-askpass-sudo" -w)
