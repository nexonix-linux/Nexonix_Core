#!/bin/sh
# Decides whether a release is needed. Env: GH_TOKEN, GITHUB_REPOSITORY, BEFORE (commit before the push).
# Writes versions.txt and prints "release=true|false".
set -eu
cd "$(dirname "$0")/.."
mkdir -p /tmp/previous
sh scripts/versions.sh > versions.txt
gh release download --repo "$GITHUB_REPOSITORY" --pattern versions.txt --dir /tmp/previous --clobber 2> /dev/null || : > /tmp/previous/versions.txt
if ! cmp -s versions.txt /tmp/previous/versions.txt; then
	echo "release=true"
	exit 0
fi
if [ -n "${BEFORE:-}" ] && git diff --name-only "$BEFORE" HEAD -- packages 2> /dev/null | grep -q .; then
	echo "A package changed but no version in packages/*/debian/changelog was raised." >&2
	exit 1
fi
echo "release=false"
