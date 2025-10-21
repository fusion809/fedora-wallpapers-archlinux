#!/bin/bash
./update.sh
content_packages=$(find . -maxdepth 1 -type d \
    | grep -vE '^\.$|\.git$' \
    | sed 's|^\./||' \
    | grep -v fedora-wallpapers)
initpwd=$(pwd)
for dir in $content_packages
do
    echo ">>> Entering $dir"
    cd "$initpwd/$dir"
    updpkgsums
    makepkg -sifC --noconfirm
done

cd $initpwd/fedora-wallpapers
makepkg -sifC --noconfirm
