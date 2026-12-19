#!/bin/bash
# Build a sandbox user ("sandvault") for running commands
set -Eeuo pipefail

#SANDBOX_PROFILE="/System/Library/PrivateFrameworks/Apple80211.framework/Versions/Current/Resources/airportd"
SANDBOX_PROFILE="$HOME/.dotfiles/airportd"

SANDBOX_PROFILE_CONTENT="$(sudo /bin/cat /System/Library/PrivateFrameworks/Apple80211.framework/Versions/Current/Resources/airportd.sb)"

SANDBOX_PROFILE_TMP="$(mktemp)".sandbox-XXXXXXX

echo "$SANDBOX_PROFILE_CONTENT" | sudo tee "$SANDBOX_PROFILE_TMP" > /dev/null

sudo /bin/chmod 0444 "$SANDBOX_PROFILE_TMP"

if ! sudo /usr/bin/sandbox-exec -f "$SANDBOX_PROFILE_TMP" /usr/bin/true $>/dev/null; then
     SANDBOX_PROFILE_ERROR="$(sudo /usr/bin/sandbox-exec -f "$SANDBOX_PROFILE_TMP" /usr/bin/true 2>&1 || true)"
     sudo rm -f "$SANDBOX_PROFILE_TMP"
fi

sudo /bin/mv -f "$SANDBOX_PROFILE_TMP" "$HOME/.dotfiles"
