#!/bin/bash

set -e

function makeLinks() {
  mkdir -p ~/.emacs.d

  local file
  for file in .zshrc .curlrc .codespellrc .djlintrc .wgetrc .gitconfig \
              .gitignore_global .hushlogin .bc .emacs.d/init.el; do
    # -i asks before replacing an existing file
    ln -si ~/Documents/Dotfiles/"$file" ~/"$file"
  done
  # sudo ln -sfn /opt/homebrew/opt/openjdk/libexec/openjdk.jdk /Library/Java/JavaVirtualMachines/openjdk.jdk
}

read -r -n 1 -p "Did you remember to install Homebrew? If not, do that first. (y/n) "
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  brew bundle
  open https://github.com/standardebooks/tools#installation
else
  open https://brew.sh
  exit 0
fi

read -r -n 1 -p "Do you want to save a copy of your Brewfile? (y/n) "
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  # Add --force to overwrite an existing Brewfile on the Desktop
  brew bundle dump --file="$HOME/Desktop/Brewfile"
fi

read -r -n 1 -p "Almost done! Do you want to continue? (y/n) "
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  makeLinks
  chsh -s /opt/homebrew/bin/zsh
fi

brew doctor || true
exec "$SHELL"