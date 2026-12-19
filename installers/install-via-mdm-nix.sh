#!/bin/sh

set -eu

scratch=$(/usr/bin/mktemp -p /tmp -d -t determinate.XXXXXXXXXX)
finish() {
  /bin/rm -rf "$scratch"
}
trap finish EXIT

realScratch=$(/bin/realpath "$scratch")

TEAM_ID="X3JQ4VPJZ6"

(/usr/sbin/pkgutil --pkg-info-plist systems.determinate.Determinate 2> /dev/null || true) > "$realScratch/installed.plist"

installedVersion=$(/usr/bin/defaults read "$realScratch/installed.plist" pkg-version 2> /dev/null|| true)

downloadUrl=$(/usr/bin/curl -w "%{url_effective}\n" -I -L -s -S https://install.determinate.systems/determinate-pkg/stable/Universal -o /dev/null)
currentlyReleased=$(echo "$downloadUrl" | /usr/bin/cut -d/ -f6 | /usr/bin/sed 's/^v//')

echo "Installed: ${installedVersion:-n/a}"
echo "Current release: $currentlyReleased"

if [ "$installedVersion" = "$currentlyReleased" ]; then
  echo "No update required."
  exit 0
fi

echo "Downloading from $downloadUrl"

/usr/bin/curl \
  --proto '=https' \
  --tlsv1.2 \
  -sSf \
  -L "$downloadUrl" \
  -o "$realScratch/Determinate.pkg"

actualTeamId=$(/usr/sbin/spctl -a -vv -t install "$realScratch/Determinate.pkg" 2>&1 | /usr/bin/awk -F '(' '/origin=/ {print $2 }' | /usr/bin/tr -d '()')

echo "Expected team ID: $TEAM_ID"
echo "Actual team ID: $actualTeamId"
if [ "$actualTeamId" != "$TEAM_ID" ]; then
  echo "Team ID did not match."
  exit 1
fi

/usr/sbin/installer -verboseR -pkg "$realScratch/Determinate.pkg" -tgt "/"

echo "Complete"
