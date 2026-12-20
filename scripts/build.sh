#!/bin/sh
# Run inside Debian 13 as root. Builds every package in packages/ into out/.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
work=${NEXONIX_PKGWORK:-/root/nexonix-pkgs}
rm -rf "$work" "$root/out"
mkdir -p "$work" "$root/out"
for dir in "$root"/packages/*/; do
	name=$(basename "$dir")
	rsync -a --chmod=D755,F644 "$dir" "$work/$name/"
	chmod 755 "$work/$name/debian/rules"
	(cd "$work/$name" && dpkg-buildpackage -b -us -uc)
done
cp "$work"/*.deb "$root/out/"
