#!/bin/sh
# Runs inside the debian:13 container so the packages are built for the system they are installed on.
set -eu
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y -qq build-essential debhelper dpkg-dev rsync librsvg2-bin fonts-dejavu-core > /dev/null
NEXONIX_PKGWORK=/tmp/nexonix-pkgs sh scripts/build.sh
