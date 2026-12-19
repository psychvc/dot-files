#!/usr/bin/env bash

source "${BASH_SOURCE%/*}/../lib/_" 

# https://github.com/MordechaiHadad/bob.git 
# https://github.com/MordechaiHadad/bob/releases/download/v4.3.0/bob-macos-arm.zip

source "${BASH_SOURCE%/*}/../lib/_"

dotheader "Setting up Bob."

require_installer package-manager
 
# Per-platform settings
case $(uname) in
Darwin)
    # commands for macOS go here
 function setup_bob_install() { 
    local url="https://github.com/MordechaiHadad/bob/releases/download/v4.3.0/bob-macos-arm.zip"
    local destination=/tmp/bob-macos-arm.zip
    local bob_dir=$HOME/.local/share/bob
        if [[ ! -d "$bob_dir/bob-macos-arm" ]]; then
          dotsay "@blue@b[[+ installing bob-macos-arm ]]"
           wget -nv $url -O $destination
           unzip -d $bob_dir $destination
    else
        dotsay "+ bob-macos-arm already setup"
    fi
}     
    ;;
Window)
     # commands for macOS go here
     if [[ ! -d $HOME/.local/share/bob ]]; then
      powershell -c "irm https://raw.githubusercontent.com/MordechaiHadad/bob/master/scripts/install.ps1 | iex"
     fi

     ;;
*) ;;
esac

   setup_bob_install
