all:
	echo "kebianos-desktop-common"
deb:
	debuild -us -uc -b
.PHONY: all deb
