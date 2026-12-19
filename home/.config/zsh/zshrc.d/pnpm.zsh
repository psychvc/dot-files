export OS_TYPE="$( uname )"
echo "pnpm.zsh running on OS_TYPE=$OS_TYPE ..."

# pnpm
export PNPM_HOME='$HOME/.local/share/pnpm'
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end
