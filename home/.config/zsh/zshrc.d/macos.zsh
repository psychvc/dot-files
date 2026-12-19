export OS_TYPE="$( uname )"
echo "macos.zsh running on OS_TYPE=$OS_TYPE ..."

# # https://github.com/ohmyzsh/ohmyzsh/blob/master/plugins/osx/osx.plugin.zsh
alias lmk="say 'Process complete.'"
alias showfiles="defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder"
# alias hidefiles="defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder"

