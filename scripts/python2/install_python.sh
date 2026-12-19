#!/bin/zsh

################################################################################################
# License Information
################################################################################################
#
# Copyright 2026 Iru, Inc.
#
# Permission is hereby granted, free of charge, to any person obtaining a copy of this
# software and associated documentation files (the "Software"), to deal in the Software
# without restriction, including without limitation the rights to use, copy, modify, merge,
# publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons
# to whom the Software is furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all copies or
# substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED,
# INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR
# PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE
# FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR
# OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
# DEALINGS IN THE SOFTWARE.
#
################################################################################################

set -eu
 
scratch=$(mktemp -p /tmp -d -t python-2.7.18-macosx10.9.pkg.XXXXXXXXXX)
finish() {
  rm -rf "$scratch"
}
trap finish EXIT

scratch_sig=$(mktemp -p /tmp -d -t python-2.7.18-macosx10.9.pkg.asc.XXXXXXXXXX)
finish() {
  rm -rf "$scratch_sig"
}
trap finish EXIT
 
realScratch=$(realpath "$scratch")
#realScratchSig=$(realpath "$scratch_sig")

#downloadUrl="$(curl -sSLf 'https://www.python.org/ftp/python/2.7.18/python-2.7.18-macosx10.9.pkg')"
#sigUrl="$(curl -sSLf 'https://www.python.org/ftp/python/2.7.18/python-2.7.18-macosx10.9.pkg.asc')"
#downloadUrl=$(curl -w "%{url_effective}\n" -I -L -s -S https://www.python.org/ftp/python/2.7.18/python-2.7.18-macosx10.9.pkg -o /dev/null)
#sigUrl=$(curl -w "%{url_effective}\n" -I -L -s -S https://www.python.org/ftp/python/2.7.18/python-2.7.18-macosx10.9.pkg.asc -o /dev/null)
 
 
curl \
  --proto '=https' \
  --tlsv1.2 \
  -sSf \
  -L "https://www.python.org/ftp/python/2.7.18/python-2.7.18-macosx10.9.pkg" \
  -o "$realScratch/python-2.7.18-macosx10.9.pkg"


#curl  \
  #--proto '=https' \
  #--tlsv1.2 \
  #-sSf \
  #-L "$sigUrl" \
  #-o "$realScratchSig/python-2.7.18-macosx10.9.pkg.asc"

echo "\n\nLocal sha256:" ; \
	shasum -a 256 "$realScratch/python-2.7.18-macosx10.9.pkg"
  
#/opt/homebrew/bin/gpg --verify  "$realScratchSig/python-2.7.18-macosx10.9.pkg.asc"

sudo installer -verboseR -pkg "$realScratch/python-2.7.18-macosx10.9.pkg" -tgt "/"

echo "Complete"



