#!/usr/bin/env bash

source "${BASH_SOURCE%/*}/../lib/_"

dotheader "SETTING UP DEVTOOLS..."


function store_password_keychain() {
local USER="_brewadmin"
local SUDO="/usr/bin/sudo"
local KEYCHAIN_SERVICE="macos-askpass-sudo"
local ASKPASS="/usr/local/bin/askpass"
local PASSWORD="8mqW7kzb4pEPGFwcUtuZ"

sudo /usr/bin/security add-generic-password -a "$USER" -s "$KEYCHAIN_SERVICE" -T "$ASKPASS" -T "$SUDO" -w "$PASSWORD" -U 2>/dev/null

}


store_password_keychain
