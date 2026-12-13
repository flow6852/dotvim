#!/bin/bash

# setup dir
BASE=$(pwd)
echo ${BASE}
if [ ! -e "${BASE}/setup.sh" ]
then
    echo "please execute in dotvim/bin"
    exit 1
fi

cd ${HOME}
unlink .vimrc
ln -s ${BASE}/../vimrc .vimrc
unlink .vim
ln -s ${BASE}/../vim .vim
cd ${BASE}

# rc settings

# mkdir -p ${HOME}/.config/denops_nvim
# cd ${HOME}/.config/denops_nvim
# ln -s ${BASE}/../init_denops.vim init.vim
# cd ${BASE}

# mkdir -p ${HOME}/.config/denops_vime
# cd ${HOME}/.config/denops_vime
# ln -s ${BASE}/../init_denops_vime.vim init.vim
# cd ${BASE}

mkdir -p ${HOME}/.config/goda_vim
cd ${HOME}/.config/goda_vim
ln -s ${BASE}/../init_goda.vim init.vim
mkdir goda-cmp
cd goda-cmp
ln -s ${BASE}/../vim/goda/config_goda-vim/goda-cmp/config.go
ln -s ${BASE}/../vim/goda/config_goda-vim/goda-cmp/main.go
cd ..
mkdir goda-pm
cd goda-pm
ln -s ${BASE}/../vim/goda/config_goda-vim/goda-pm/main.go
cd ${BASE}

mkdir -p ${HOME}/.config/goda_vime
cd ${HOME}/.config/goda_vime
ln -s ${BASE}/../init_goda_vime.vim init.vim
mkdir goda-cmp
cd goda-cmp
ln -s ${BASE}/../vim/goda/config_goda-vime/goda-cmp/config.go
ln -s ${BASE}/../vim/goda/config_goda-vime/goda-cmp/main.go
cd ..
mkdir goda-pm
cd goda-pm
ln -s ${BASE}/../vim/goda/config_goda-vime/goda-pm/main.go
cd ${BASE}

