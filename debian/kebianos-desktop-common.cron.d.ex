#
# Regular cron jobs for the kebianos-desktop-common package.
#
0 4	* * *	root	[ -x /usr/bin/kebianos-desktop-common_maintenance ] && /usr/bin/kebianos-desktop-common_maintenance
