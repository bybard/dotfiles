#!/usr/bin/env bash
set -e

echo "Installing CLI tools..."
sudo apt update
sudo apt install -y vim git curl wget fzf ripgrep bat zoxide

# Install Starship prompt
curl -sS https://starship.rs/install.sh | sh -s -- -y

# Install Vim plugins
mkdir -p ~/.vim/pack/default/start
clone_plugin() {
  [ -d "$HOME/.vim/pack/default/start/$2" ] || git clone "$1" "$HOME/.vim/pack/default/start/$2"
}
clone_plugin https://github.com/morhetz/gruvbox.git gruvbox
clone_plugin https://github.com/itchyny/lightline.vim lightline.vim
clone_plugin https://github.com/tpope/vim-commentary vim-commentary
clone_plugin https://github.com/tpope/vim-surround vim-surround
clone_plugin https://github.com/junegunn/fzf.vim fzf.vim

# Restore dotfiles
mkdir -p ~/.config ~/.vim/undodir
cp ~/dotfiles/.vimrc ~/.vimrc
cp ~/dotfiles/.bashrc ~/.bashrc
cp ~/dotfiles/.gitconfig ~/.gitconfig
[ -f ~/dotfiles/.inputrc ] && cp ~/dotfiles/.inputrc ~/.inputrc
[ -f ~/dotfiles/.config/starship.toml ] && cp ~/dotfiles/.config/starship.toml ~/.config/starship.toml

echo "Done! Restart your terminal or run: source ~/.bashrc"
echo "(Remember to manually copy windows-terminal-settings.json back to Windows Terminal if needed.)"
