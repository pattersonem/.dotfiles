This repository is for managing my dotfile preferences.

Getting Started
---------------

The simplest setup clones this repo in a `.dotfiles` directory in your home directory,
then run `stow` from the `.dotfiles` directory to symlink these files to your
home directory.

```
cd ~
git clone <this-repo>
cd .dotfiles
stow .
```

If you already have some dot files in your home directory, these could clash.


Getting Stow
------------

If you don't have `stow`, your Linux package manager should have it. 

On MacOS, you can brew install it, but if you prefer not to brew, here
is a way to install it to `~/.local/bin`, assuming that's on the `PATH`.
Adapt to your `PATH` and download location preferences.

```
cd ~/Downloads
# any gnu mirror, but I used this one for illinois
# no wget in my env
# wget https://mirror.team-cymru.com/gnu/stow/stow-2.4.1.tar.gz
curl -O https://mirror.team-cymru.com/gnu/stow/stow-2.4.1.tar.gz
tar -xvf stow-2.4.1.tar.gz
cd stow-2.4.1
./configure --prefix=$HOME/.local
make install
stow --version
```

Getting other prerequisites
---------------------------

Notes and scripts for installing tools that use these dotfiles can be
found in the `setup` folder.

