export OS_TYPE="$( uname )"
echo "gitstatus.zsh running on OS_TYPE=$OS_TYPE ..."

status() {
    local req_id=id
    local dir=$PWD
    echo -nE $req_id$'\x1f'$dir$'\x1e' | /usr/local/bin/gitstatusd | {
      local resp
      IFS=$'\x1f' read -rd $'\x1e' -A resp && print -lr -- "${(@qq)resp}"
    }
}

status "$@"
