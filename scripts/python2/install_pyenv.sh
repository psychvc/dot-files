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

#scratch="$(mktemp -- /tmp/v2.8.14.xxxxx)"
#finish() {
  #rm -rf "$scratch"
#}
#trap finish EXIT
 
#curl -fsSLo  "$scratch" "https://github.com/pyenv/pyenv/archive/refs/tags/v2.8.14.tar.gz" 

#chmod +x -- "$realScratch"  

#mv -- "$realScratch" ~/Downloads/pyenv-scratch

#echo "Complete"

function install_pyenv() {
 local tmp
 tmp="$(mktemp -d)"
 /opt/homebrew/bin/wget -q "$tmp" "https://github.com/pyenv/pyenv/archive/refs/tags/v2.8.13.zip"
 mv -- "$tmp" ~/Downloads
}
 install_pyenv

 echo "Complete" 
 

