function cargo  {
	unset -f cargo
  export CARGO_HOME=$HOME/.local/share/cargo
  	. "$CARGO_HOME/env"
  cargo  "${@}"
}

