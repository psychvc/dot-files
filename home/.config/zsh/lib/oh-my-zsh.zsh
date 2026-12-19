export OS_TYPE="$( uname )"
echo "excuted lib/ohymyzsh.zsh  running on OS_TYPE=$OS_TYPE ..."

# Set ZSH_CUSTOM to the path where your custom config files
# and plugins exists, or else we will use the default custom/
if [[ -z "$ZSH_CUSTOM" ]]; then
    ZSH_CUSTOM="${ZDOTDIR:-$HOME/.config/zsh}/custom"
fi

is_plugin() {
  local base_dir=$1
  local name=$2
  test -f $base_dir/plugins/$name/$name.plugin.zsh \
    || test -f $base_dir/plugins/$name/_$name
}
# Add all defined plugins to fpath. This must be done
# before running compinit.
for plugin ($plugins); do
  if is_plugin $ZSH_CUSTOM $plugin; then
    fpath=($ZSH_CUSTOM/plugins/$plugin $fpath)
  elif is_plugin ${ZDOTDIR:-$HOME/.config/zsh} $plugin; then
    fpath=(${ZDOTDIR:-$HOME/.config/zsh}/plugins/$plugin $fpath)
  fi
done

# Load and run compinit
autoload -U compinit
compinit -i


# Load all of the plugins that were defined in ~/.zshrc
for plugin ($plugins); do
  if [ -f $ZSH_CUSTOM/plugins/$plugin/$plugin.plugin.zsh ]; then
    source $ZSH_CUSTOM/plugins/$plugin/$plugin.plugin.zsh
  elif [ -f ${ZDOTDIR:-$HOME/.config/zsh}/plugins/$plugin/$plugin.plugin.zsh ]; then
    source ${ZDOTDIR:-$HOME/.config/zsh}/plugins/$plugin/$plugin.plugin.zsh
  fi
done

# Load all of your custom configurations from custom/
for config_file ($ZSH/*.zsh(N)); do
  source $config_file
done
unset config_file


export ZSH_THEME="random_theme"


function rd_themes {
 if [[ $ZSH_THEME = "random_theme" ]]; then
   themes=( "${ZDOTDIR:-$HOME/.config/zsh}/themes/"*.zsh-theme
            "$ZSH_CUSTOM/"*/*.zsh-theme
          ) # themes=("$ZSH_CUSTOM/"*/*.zsh-theme)
   random_theme="${themes[$((RANDOM % ${#themes[@]}))]}"
   export ZSH_THEME="${random_theme##*/}"
   export ZSH_THEME="${random_theme%.zsh-theme}"
   source "$random_theme"
   echo "... random theme '$random_theme' loaded ...."
 fi
}

rd_themes

function theme {
    : ${1:=random} # Use random theme if none provided

    if [[ -f "$ZSH_CUSTOM/$1/$1.zsh-theme" ]]; then
        source "$ZSH_CUSTOM/$1/$1.zsh-theme"
    elif [[ -f "$ZDOTDIR/themes/$1.zsh-theme" ]]; then
       source  "$ZDOTDIR/themes/$1.zsh-theme" 
    else
        echo "$0: Theme '$1' not found"
        return 1
   fi
}

function _theme {
    _arguments "1: :($(lstheme))"
}

compdef _theme theme


function lstheme {
    # Resources:
    # http://zsh.sourceforge.net/Doc/Release/Expansion.html#Modifiers
    # http://zsh.sourceforge.net/Doc/Release/Expansion.html#Glob-Qualifiers
    {
        # Show themes inside $ZSH_CUSTOM (in any subfolder)
        # Strip $ZSH_CUSTOM/themes/ and $ZSH_CUSTOM/ from the name, so that it matches
        # the value that should be written in $ZSH_THEME to load the theme.
        print -l "$ZSH_CUSTOM"/*/*.zsh-theme(.N:t:r)

        print -l "$ZDOTDIR"/themes/*.zsh-theme(.N:t:r)
    } | sort -u | fmt -w $COLUMNS
}
