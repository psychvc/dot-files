#!/usr/bin/env zsh
#


function install_b2() {
  sudo pip3 install --upgrade  --user --break-system-packages
}

function install_brew() {
  local install
  install="$(mktemp)"
  curl -fsSLo "$install" https://raw.githubusercontent.com/Homebrew/install/master/install.sh
  bash -- "$install" </dev/null
  rm -- "$install"
}

function fix_locale() {
  sudo tee /etc/default/locale >/dev/null <<<'LC_ALL="C.UTF-8"'
}

function enable_sshd() {
  if [[ ! -f /etc/ssh/sshd_config.dist ]]; then
    sudo cp /etc/ssh/sshd_config /etc/ssh/sshd_config.dist
  fi
}

  
cat << EOF | sudo tee /etc/ssh/sshd_config

ClientAliveInterval 60
AcceptEnv TERM
X11Forwarding no
X11UseLocalhost no
PermitRootLogin no
AllowTcpForwarding no
AllowAgentForwarding no
AllowStreamLocalForwarding no
AuthenticationMethods publickey
PrintLastLog no
PrintMotd no
END 


  if [[ ! -e ~/.ssh/authorized_keys ]]; then
    cp ~/.ssh/github.pub  ~/.ssh/authorized_keys
  fi



function main() {

  install_b2 

  fix_locale

  enable_sshd
}

main "$@"
