all:
	echo "kebianos-desktop-common"
deb:
	dpkg-buildpackage --no-sign
.PHONY: all deb
