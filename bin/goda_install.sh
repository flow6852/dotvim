#!/bin/bash
#

mkdir -p ~/.cache/goda_vim_shared/goda-pm/repos/github.com/Shougo
mkdir -p ~/.cache/goda_vim/goda-pm/
mkdir -p ~/.cache/goda_vime/goda-pm/

cd ~/.cache/goda_vim/goda-pm/
ln -s ~/.cache/goda_vim_shared/goda-pm/repos
cd ~/.cache/goda_vime/goda-pm/
ln -s ~/.cache/goda_vim_shared/goda-pm/repos

cd ~/.cache/goda_vim_shared/goda-pm/repos/github.com/Shougo

git clone https://github.com/Shougo/goda.vim

git clone https://github.com/Shougo/goda-pm-ext-lazy.vim
git clone https://github.com/Shougo/goda-pm-ext
git clone https://github.com/Shougo/goda-pm.vim
