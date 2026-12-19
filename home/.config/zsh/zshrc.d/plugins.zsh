# plugin variables
export OS_TYPE="$( uname )"
echo "plugins.zsh running on OS_TYPE=$OS_TYPE ..."

ANTIDOTE_PLUGIN_HOME="${ZDOTDIR:-$HOME/.config/zsh}/vendor/antidote"
[[ -d $ANTIDOTE_PLUGIN_HOME ]] ||
git clone --depth=1 --recursive https://github.com/mattmc3/antidote.git $ANTIDOTE_PLUGIN_HOME

export ADOTDIR="${ADOTDIR:-$HOME/.antigen}"

source ${ZDOTDIR}/vendor/antigen.zsh

antigen bundle robbyrussell/oh-my-zsh plugins/git

antigen bundle robbyrussell/oh-my-zsh plugins/fasd

# what is this????
if [ ! -f ~/.config/dotfiles/no-nvm ]; then
  antigen bundle robbyrussell/oh-my-zsh plugins/nvm
fi

antigen bundle robbyrussell/oh-my-zsh plugins/pyenv

if [ ! -f ~/.config/dotfiles/rbenv ]; then
  antigen bundle robbyrussell/oh-my-zsh plugins/rvm
else
  antigen bundle robbyrussell/oh-my-zsh plugins/rbenv
fi


antigen bundle robbyrussell/oh-my-zsh plugins/vi-mode
antigen bundle robbyrussell/oh-my-zsh plugins/zsh_reload

antigen bundle dbalatero/fzf-git
antigen bundle DarrinTisdale/zsh-aliases-exa
antigen bundle chriskempson/base16-shell
antigen bundle wookayin/fzf-fasd
antigen bundle twang817/zsh-ssh-agent
antigen bundle zsh-users/zsh-completions
antigen bundle zdharma/fast-syntax-highlighting
antigen bundle hlissner/zsh-autopair
antigen bundle eventi/noreallyjustfuckingstopalready
antigen bundle chrissicool/zsh-256color

#antigen theme romkatv/powerlevel10k

antigen apply

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
[ -f /opt/homebrew/etc/profile.d/autojump.sh ] && . /opt/homebrew/etc/profile.d/autojump.sh

eval "$(direnv hook zsh)"
eval "$(fasd --init auto)"

# export PATH=/usr/local/Cellar/z/1.9/etc/profile.d/z.sh:$PATH
