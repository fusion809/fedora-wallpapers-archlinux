#!/bin/bash
latest_fedver=$(wget -cqO- https://github.com/fedoradesign/backgrounds/releases/latest | grep "\-backgrounds" | sed 's/.*f//g' | tail -n 1 | sed 's/-backgrounds.*//g')
latest_pkgver=$(wget -cqO- https://github.com/fedoradesign/backgrounds/releases/latest | grep "\-backgrounds" | sed 's/.*f//g' | tail -n 1 | sed 's/.*-backgrounds-//g' | sed 's|</h1>||g')
fedver=$(ls | grep "f[0-9]*-backgrounds" | sed 's/f//g' | sed 's/-backgrounds//g' | sort -n | tail -n 1)
pkgver=$(cat "f$fedver-backgrounds"/PKGBUILD | grep "^pkgver=" | sed 's/pkgver=//g')
if [[ $fedver == $latest_fedver ]]; then
	if [[ $pkgver != $latest_pkgver ]]; then
		sed -i -e "s|$pkgver|$latest_pkgver|g" f$fedver-backgrounds/PKGBUILD
		cd f$fedver-backgrounds
		updpkgsums
		makepkg -sifC --noconfirm
	else
		echo "Packages are up to date!"
	fi
else
	cp -a f$fedver-backgrounds f$latest_fedver-backgrounds
	cd f$latest_fedver-backgrounds
	sed -i -e "s|$pkgver|$latest_pkgver|g" \
	       -e "s|$fedver|$latest_fedver|g"	f$latest_fedver-backgrounds/PKGBUILD
	cd f$latest_fedver-backgrounds
	updpkgsums
	makepkg -sifC --noconfirm
fi
