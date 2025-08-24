#!/usr/bin/env bash

# Only mac ATM, fixed version 0.11.3 (not checked, just used).

# Install nvim to .local/Library/nvim/0.11.3/nvim-macos-x86_64/bin/nvim
# Link to ~/.local/bin/nvim
#
# Latest: curl -LO https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-x86_64.tar.gz
download_dir=$(mktemp -d)
trap 'rm -rf "$download_dir"' EXIT

cd $download_dir
echo "Downloading nvim in $(pwd)..."
curl -LO https://github.com/neovim/neovim/releases/download/v0.11.3/nvim-macos-x86_64.tar.gz

tar_file="nvim-macos-x86_64.tar.gz"
if  [ -f $tar_file ]; then
  echo "Downloaded $tar_file."
  echo "Extracting $tar_file..."
  # xattr -c $tar_file
  tar xzf $tar_file
  echo "Extracted $tar_file"
else
  echo "Download failed."
  exit 1
fi

dest_parent=~/.local/Library/nvim/0.11.3
dest_dir="$dest_parent/nvim-macos-x86_64"
dest_bin="$dest_dir/bin/nvim"
mkdir -p "$dest_parent"
if [ -d "$dest_dir" ]; then
  echo "Aborting. Destination directory already exists."
  echo "Manually remove $dest_dir if you would like to reinstall."
  exit 2
else
  mv nvim-macos-x86_64 $dest_parent
  echo "Installed nvim to $dest_bin"
fi

if [ -f $dest_bin ]; then
  cd ~/.local/bin
  if [ -f nvim ]; then
    echo "Unlinking previous symbolic link"
    rm nvim
  fi
  ln -s $dest_bin nvim
  echo "Linked ~/.local/bin/nvim to $dest_bin"
  echo "Installation complete."
else
  echo "No binary to link. Install failed."
fi

