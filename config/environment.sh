#!/usr/bin/env bash
# shellcheck disable=SC2034
# Used by `setup-environment-commands`
# Place all export declarations `export VAR` at the start, before their definitions/assignments `VAR=...`, otherwise no bash v3 compatibility

# To enable caching, uncomment the following line:
#__cache || exit $?

# export NVM_DIR HOMEBREW_ARCH PYENV_VERSION HOMEBREW_RUBY_VERSION # ...

# NVM_DIR="$HOME/.nvm"
# ^ Used by: setup-environment-commands, setup-node

# HOMEBREW_ARCH='x86_64' # 'arm64e'
# ^ If you are on Apple Silicon, use 'x86_64' to have Homebrew installed and run as if it were on Apple Intel.
# ^ Used by: setup-environment-commands, setup-mac-brew, brew

# PYENV_VERSION='3.10.0'  # only accepts full versions
# ^ Not currently used by: setup-environment-commands, setup-python

# HOMEBREW_RUBY_VERSION='default'
# ^ Used by: setup-environment-commands, setup-ruby

export DOROTHY
export NVM_DIR="$HOME/.nvm"
export HOMEBREW_RUBY_VERSION='4.0.10'
export BASH_PRINTF_Q_ESCAPES_TILDE='yes'
export ALSA_CONFIG_PATH="$XDG_CONFIG_HOME/alsa/asoundrc"
export ANDROID_SDK_HOME="${XDG_CONFIG_HOME:-$HOME/.config}/android"
export CABAL_CONFIG="$XDG_CONFIG_HOME"/cabal/config
export CABAL_DIR="$XDG_CACHE_HOME"/cabal
export CARGO_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/cargo"
export GEM_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/gem"
export GEM_SPEC_CACHE="$XDG_CACHE_HOME/gem"
export GNUPGHOME="${XDG_DATA_HOME:-$HOME/.local/share}/gnupg"
export GOPATH="${XDG_DATA_HOME:-$HOME/.local/share}/go"
export HISTFILE="${XDG_DATA_HOME:-$HOME/.local/share}/history"
export INPUTRC="${XDG_CONFIG_HOME:-$HOME/.config}/readline/inputrc"
export IRBRC="${XDG_CONFIG_HOME:-$HOME/.config}/irb/irbrc"
export LESSHISTFILE="-"
export NVM_DIR="$XDG_DATA_HOME"/nvm
export PASSWORD_STORE_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/password-store"
export OCTAVE_HISTFILE="${XDG_CACHE_HOME:-$HOME/.cache}/octave-hsts"
export PYENV_ROOT="${XDG_DATA_HOME:-$HOME/.local/share}/pyenv"   
export STACK_ROOT="${XDG_DATA_HOME:-$HOME/.local/share}/stack"
export TMUX_TMPDIR="$XDG_RUNTIME_DIR"
export WGETRC="${XDG_CONFIG_HOME:-$HOME/.config}/wget/wgetrc"
export ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"
export FZF_DEFAULT_OPTS="--layout=reverse --height 40%"
export GIT_REPOS="$HOME/github"
export BREW_CORE="$BREW_PREFIX/Library/Taps/homebrew/homebrew-core"
export GHOSTTY_RESOURCES_DIR="${GHOSTTY_RESOURCES_DIR:-/Applications/Ghostty.app/Contents/Resources/ghostty}"
export DOROTHY_ENVIRONMENT="yes"
export GIT_REPOS="$HOME/github"
export SSH_AUTH_SOCK="$HOME/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock"
export __GIT_PROMPT_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh/zsh-prompt"
