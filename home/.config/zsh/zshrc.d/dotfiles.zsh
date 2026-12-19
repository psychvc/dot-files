export OS_TYPE="$( uname )"
echo "dotfiles.zsh running on OS_TYPE=$OS_TYPE ..."

export DOTFILES=~/.dotfiles
alias dotf='cd "$DOTFILES"'
alias dotfed='cd "$DOTFILES" && ${VISUAL:-${EDITOR:-vim}} .'
alias myzsh='cd "$DOTFILES/home/.config/zsh"; vim ./.zshrc;'
alias myzprofile='cd "$DOTFILES/home/.config/zsh"; vim ./.zprofile;'
alias myzshenv='cd "$DOTFILES/home/.config/zsh"; vim ./.zshebv;'
