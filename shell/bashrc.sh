# shellcheck disable=SC2144,SC2148

LASTCHANGE=$(date)

export LASTCHANGE="$LASTCHANGE v056 @.bashrc"

echo $LASTCHANGE

[[ -s /etc/profile ]] && [[ -f /etc/profile ]] && . /etc/profile

[[ -f ~/.config/macos-askpass/env.sh ]] && .  ~/.config/macos-askpass/env.sh

eval "$(dircolors ~/.dircolors)"

DOROTHY=~/.dotfiles
# Current shell PID
declare -i SHELL_PID

SHELL_PID="$(ps -opid $$ | tail -n 1)"

# compute base directory
shell="$(ps -o command $$ | tail -n 1 | awk '{print $0}' \
              | grep -o -e '^[\/a-z-][/a-z]\+' | awk -F '[/-]' '{print $NF}')"


if [[ $shell == zsh ]]
then
  DOTFILES=$(cd -P -- "$(dirname -- "$0")" \
                 && printf '%s\n' "$(pwd -P)/$(basename -- "$0")" | sed 's/\/shellrc\.sh//g')
else
  DOTFILES="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
fi

export DOTFILES

function reload() {
  source "$DOROTHY/sources/environment.sh"
  source "$DOROTHY/sources/interactive.sh"
}

reload


# Enable the subsequent settings only in interactive sessions
case $- in
  *i*) ;;
    *) return;;
esac

# function commands

#if [ -f $HOME/.lib.d/utils/cout.sh ]; then
 #. "$HOME/.lib.d/utils/cout.sh"
#elif [ -f "$DOROTHY/lib.d/utils/cout.sh" ]; then
 #. "$DOROTHY/lib.d/utils/cout.sh"
#fi

#if [ -f "$HOME/.lib.d/custom_cmds.sh" ]; then
 # . "$HOME/.lib.d/custom_cmds.sh"
#elif [ -f "$DOROTHY/lib.d/custom_cmds.sh" ]; then
 #. "$DOROTHY/lib.d/custom_cmds.sh"
#fi

if command -v dircolors >/dev/null 2>&1; then
  eval "$(dircolors ~/.dircolors)"
fi

if [[ -f $HOME/.bash.d/init.sh ]]; then
   . "$HOME/.bash.d/init.sh"
elif [[ -f $DOROTHY/bash.d/init.sh ]]; then
   . "$DOROTHY/bash.d/init.sh"
fi

if [[ -f $HOME/.plugin.d/_ ]]; then
   . "$HOME/.plugin.d/_"
elif [[ -f  $DOROTHY/plugin.d/_ ]]; then
  . "$DOROTHY/plugin.d/_"
fi


if [[ -f "${GIT_REPOS}/Bash-Complete-Menu/bash_complete_menu.sh" ]]
then
    source "${GIT_REPOS}/Bash-Complete-Menu/bash_complete_menu.sh"
    bind -x '"\C-i":bash_complete_menu'
else
    bind 'TAB:complete'
fi

if [[ ! -h "${HOME}/.inputrc" ]]
then
    rm -f "${HOME}/.inputrc"
    ln -s "${DOROTHY}/home/.config/readline/inputrc" "${HOME}/.inputrc"
fi

shopt -s nullglob

BASH_THEME='random_theme'

function rd_themes {
   shopt -s nullglob
 if [[ $BASH_THEME = "random_theme" ]]; then
   themes=( $DOROTHY/themes/*/*bash-theme )
   random_theme="${themes[$((RANDOM % ${#themes[@]}))]}"
   export BASH_THEME="${random_theme##*/}"
   export BASH_THEME="${random_theme%.bash-theme}"
   source "$random_theme"
   echo "... random theme '$random_theme' loaded ...."
 fi
   shopt -u nullglob
}

rd_themes

unset BASH_THEME
unset themes
unset random_theme
unset RANDOM


# Raise file descriptor limit for development
ulimit -n 102400 2>/dev/null


. "$HOME/.cargo/env"
