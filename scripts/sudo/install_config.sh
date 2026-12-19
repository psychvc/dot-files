#!/bin/bash
# Build a sandbox user ("sandvault") for running commands
set -Eeuo pipefail

SOURCE="${BASH_SOURCE[0]}"
while [[ -L "$SOURCE" ]]; do
    SOURCE_DIR="$(cd -P "$(dirname "$SOURCE")" && pwd -P)"
    SOURCE="$(readlink "$SOURCE")"
    [[ "$SOURCE" = /* ]] || SOURCE="$SOURCE_DIR/$SOURCE"
done

heredoc(){ IFS=$'\n' read -r -d '' "${1}" || true; }

readonly tmp="tmp"

readonly SUDOERS_FILE="/etc/sudoers.${tmp//./_}"
readonly SUDOERS_FILE_LEGACY="/etc/sudoers.tmp"

heredoc SUDOERS_CONTENT << EOF
# Sample /etc/sudoers file.
#
# This file MUST be edited with the 'visudo' command as root.
#
# See the sudoers man page for the details on how to write a sudoers file.
##
# Override built-in defaults
##
Defaults     env_reset
Defaults     env_keep += "BLOCKSIZE" 
Defaults     env_keep += "COLORFGBG COLORTERM"
Defaults     env_keep += "__CF_USER_TEXT_ENCODING"
Defaults     env_keep += "CHARSET LANG LANGUAGE LC_ALL LC_COLLATE LC_CTYPE"
Defaults     env_keep += "LC_MESSAGES LC_MONETARY LC_NUMERIC LC_TIME" 
Defaults     env_keep += "LINES COLUMNS"
Defaults     env_keep += "LSCOLORS" 
Defaults     env_keep += "TZ"
Defaults     env_keep += "DISPLAY XAUTHORIZATION XAUTHORITY"
Defaults     env_keep += "EDITOR VISUAL" 
Defaults     env_keep += "HOME"
Defaults     env_keep += "MAIL"
Defaults     env_keep += "ENV"


Defaults     secure_path="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

Defaults     lecture_file = "/etc/sudo_lecture"
Defaults     !use_pty
Defaults     exec_background
Defaults     !pam_silent


# User_AliasADMINS = millert, dowdy, mikef .
# CMD  Groups of commands.  Often used to group related commands together
#
# User privilege specification
root ALL=(ALL:ALL) ALL

# Uncomment to allow members of group wheel to execute any command 
%wheel ALL=(ALL:ALL) NOPASSWD: ALL
%admin ALL=(ALL:ALL) NOPASSWD: ALL
%_brewadmin ALL=(ALL:ALL) NOPASSWD: ALL
 
# Defaults targetpw  # Ask for the password of the target user
# ALL ALL=(ALL:ALL) ALL  # WARNING: only use this together with 'Defaults targetpw'

## Read drop-in files from /etc/sudoers.d
@includedir /etc/sudoers.d
EOF

    SUDOERS_TMP="$(sudo /usr/bin/mktemp "$(dirname "$SUDOERS_FILE")/.sudoers.XXXXXXXX")"
    # shellcheck disable=SC2154 # SUDOERS_CONTENT is referenced but not assigned (yes it is)
    echo "$SUDOERS_CONTENT" | sudo tee "$SUDOERS_TMP" > /dev/null
    sudo /bin/chmod 0444 "$SUDOERS_TMP"

   
   if sudo visudo -c -f "$SUDOERS_TMP" &>/dev/null; then
        sudo /bin/mv -f "$SUDOERS_TMP" "$SUDOERS_FILE"
        if [[ "$SUDOERS_FILE_LEGACY" != "$SUDOERS_FILE" ]]; then
            sudo rm -f "$SUDOERS_FILE_LEGACY"
        fi
    else
        error "Failed to create valid sudoers file"
        sudo rm -f "$SUDOERS_TMP"
        abort "Sudoers configuration failed"
   fi

