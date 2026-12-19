#!/bin/bash -e

# Per-platform settings
case $(uname) in
Darwin)
	echo "Setting up NEOVIM..."
	;;
Linux)
	# commands for Linux go here

	# for running nvim.appimage
	sudo apt install fuse

	# for building neovim plugins
	sudo apt install make cmake gcc g++ clang
	;;
FreeBSD)
	# commands for FreeBSD go here
	;;
MINGW64_NT-*)
	# commands for Git bash in Windows go here
	;;
*) ;;
esac

echo "About to remove default neovim dirs, continue? (y/n)"
read -r response
if [[ $response =~ ^([yY][eE][sS]|[yY])$ ]]; then
	rm -rf ~/.config/nvim
	rm -rf ~/.local/share/nvim
	rm -rf ~/.state/nvim
	rm -rf ~/.cache/nvim
fi

echo "For git clone to succeed, you must remove pre-existing distros."
echo "This is required for first-time install, as dotfiles installer have created the dirs."
echo "If doing this, you must re-run the dotfiles installer script after running this script."
echo "Do you want to remove the distro dirs in ~/.config? (y/n)"
read -r response
if [[ $response =~ ^([yY][eE][sS]|[yY])$ ]]; then
	rm -rf ~/.config/LazyVim
	rm -rf ~/.config/NvChad
	rm -rf ~/.config/AstroNvim
	rm -rf ~/.config/kickstart
  rm -rf ~/.config/kickstart-modular.nvim
	rm -rf ~/.config/NormalVim
	rm -rf ~/.config/neovim-for-newbs
  rm -rf ~/.config/nvim-fredrik
	echo "NOTE: after installation, you must re-run the dotfiles installer."
fi

echo "About to install (git clone) neovim distros, continue? (y/n)"
read -r response
if [[ $response =~ ^([yY][eE][sS]|[yY])$ ]]; then
	if [ ! -d "$HOME/.config/LazyVim" ]; then
		git clone --recursive https://github.com/LazyVim/starter.git ~/.config/LazyVim --depth 1
	else
		echo "LazyVim already exists, skipping"
	fi

	if [ ! -d "$HOME/.config/NvChad" ]; then
		git clone https://github.com/NvChad/NvChad ~/.config/NvChad --depth 1
	else
		echo "NvChad already exists, skipping"
	fi

	if [ ! -d "$HOME/.config/AstroNvim" ]; then
		git clone https://github.com/AstroNvim/AstroNvim.git ~/.config/AstroNvim --depth 1
	else
		echo "AstroNvim already exists, skipping"
	fi

	if [ ! -d "$HOME/.config/kickstart" ]; then
		git clone https://github.com/nvim-lua/kickstart.nvim.git ~/.config/kickstart --depth 1
	else
		echo "kickstart already exists, skipping"
	fi

	if [ ! -d "$HOME/.config/kickstart-modular.nvim" ]; then
		git clone https://github.com/dam9000/kickstart-modular.nvim.git ~/.config/kickstart-modular.nvim --depth 1
	else
		echo "kickstart-modular.nvim already exists, skipping"
	fi

	if [ ! -d "$HOME/.config/NormalVim" ]; then
		git clone https://github.com/NormalNvim/NormalNvim.git ~/.config/NormalVim --depth 1
	else
		echo "NormalVim already exists, skipping"
	fi

	if [ ! -d "$HOME/.config/neovim-for-newbs" ]; then
	  git clone https://github.com/cpow/neovim-for-newbs ~/.config/neovim-for-newbs --depth 1
	 else
		echo "NormalVim already exists, skipping"
	fi

         if [ -d "$HOME/.config/nvim-mollew" ]; then
          git clone https://github.com/molleweide/mollew-config.nvim.git  ~/.config/nvim-mollew --depth 1
         else
          echo "Nvim-mollew already exists, skipping"
        fi


  if [ ! -d "$HOME/.config/nvim-fredrik" ]; then
    git clone https://github.com/fredrkl/nvimsetup.git ~/.config/nvim-fredrik --depth 1
  else
    echo "Nvim-fredrik  exists, skipping"
  fi

fi

echo "Neovim uses rust/cargo for some plugins. On first-time install, you must run rustup-init."
echo "Do you wish to run rustup-init, making cargo available? (y/n)"
read -r response
if [[ $response =~ ^([yY][eE][sS]|[yY])$ ]]; then
	~/.dotfiles/commands/rustup-init
fi
