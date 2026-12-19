typeset -A hg fx fg bg

fx=(
  reset     "%{0m%}"
  bold      "%{1m%}" no-bold      "%{%}"
  dim       "%{2m%}" no-dim       "%{%}"
  italic    "%{3m%}" no-italic    "%{%}"
  underline "%{4m%}" no-underline "%{%}"
  blink     "%{5m%}" no-blink     "%{m%}"
  reverse   "%{7m%}" no-reverse   "%{m%}"
)

# Build the tables with array operations instead of a 256-iteration loop
() {
  setopt localoptions noksharrays
  local -a codes fg bg
  codes=({000..255})
  fg=( "%{"$'\e'"[38;5;"${^codes}"m%}" )
  bg=( "%{"$'\e'"[48;5;"${^codes}"m%}" )
  FG=( ${codes:^fg} )
  BG=( ${codes:^bg} )
}

local ret_status="%(?:%{$fg_bold[green]%}➜ :%{$fg_bold[red]%}➜ )"
PROMPT='${ret_status} %{$fg[cyan]%}%c%{$reset_color%} $(git_prompt_info)
%=> %'

ZSH_THEME_GIT_PROMPT_PREFIX="%{$fg_bold[blue]%}git:(%{$fg[red]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%} "
ZSH_THEME_GIT_PROMPT_DIRTY="%{$fg[blue]%}) %{$fg[yellow]%}✗"
ZSH_THEME_GIT_PROMPT_CLEAN="%{$fg[blue]%})"
