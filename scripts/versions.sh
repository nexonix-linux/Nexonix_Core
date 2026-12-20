#!/bin/sh
# Prints "<source> <version>" for every package, taken from debian/changelog.
cd "$(dirname "$0")/../packages" || exit 1
for dir in */; do
	sed -n '1s/^\([^ ]*\) (\([^)]*\)).*/\1 \2/p' "${dir}debian/changelog"
done | sort
