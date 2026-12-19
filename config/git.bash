#!/usr/bin/env bash
# shellcheck disable=SC2034
# Used by `setup-git`, `ssh-helper`, use `--configure` to (re)configure this
# Do not use `export` keyword in this file

GPG_SIGNING_KEY='ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK3qm/4T2CJbozjezs5OIXt9INMlJ/O229zEfb+kTx0v'
GPG_SIGNING_AGENT='op'    # 'op' for 1password, 'krypton' for Krypt.co, 'default' for system default
SSH_IDENTITY_AGENT='op'   # 'op' for 1password, 'krypton' for Krypt.co, 'default' for system default

GIT_DEFAULT_BRANCH='main'
GIT_PROTOCOL='ssh' # 'https', or 'ssh'
GIT_NAME='Chatpong Voranartaksorn'
GIT_EMAIL='chatpong.dvm@gmail.com'
# MERGE_TOOL=''
GITHUB_USERNAME='psychvc'
# GITLAB_USERNAME=''
