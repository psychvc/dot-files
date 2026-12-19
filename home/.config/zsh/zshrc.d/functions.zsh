p10k_antigen() {
  . ~/.antigen/bundles/romkatv/powerlevel10k/powerlevel10k.zsh-theme.antigen-compat
}

p10k_pure() {
  . ~/.antigen/bundles/romkatv/powerlevel10k/config/p10k-pure.zsh
}

pt() {
 sudo /opt/local/bin/port "$@"
}

lch() {
 sudo /bin/launchctl  "$@"
}

