#!/bin/sh

dir=$(pwd)

ln -sf $dir/.bashrc ~/
ln -sf $dir/nvim ~/.config/
ln -sf $dir/alacritty ~/.config/
ln -sf $dir/mpv ~/.config/
ln -sf $dir/tmux ~/.config/
ln -sf $dir/starship.toml ~/.config/
