# Nexonix Core

The system packages of Nexonix Linux, released on their own so installed systems get updates through `apt`.

## Overview

Nexonix Linux is a Debian-based GNOME distribution. What makes it Nexonix is a handful of small `.deb` packages: branding, desktop defaults and the key of the Nexonix APT repository. Nexonix Core is where they live.

They are kept apart from the ISO on purpose. The ISO only selects packages, so a change to one of them reaches an installed system through a normal `apt upgrade`, without a new ISO. Every package has its own version; a release contains all packages, but `apt` offers an update only for the ones whose version was raised.

## Features

- `nexonix-branding`: `os-release`, `issue`, fastfetch logo, GRUB theme, Plymouth splash, wallpaper and login screen logo
- `nexonix-desktop-settings`: GNOME defaults (favourite apps, window buttons, accent) as a gschema override
- `nexonix-desktop`: metapackage that depends on everything a Nexonix desktop should have
- `nexonix-archive-keyring`: public key and source file of the Nexonix APT repository
- One GitHub Release with every `.deb`, published by a pipeline when a package version changes
- The packages are served to installed systems by the signed APT repository of [Nexonix_Docs](../Nexonix_Docs)

## Technologies Used

- [Debian](https://www.debian.org/) source packages with debhelper
- Shell scripts for the build and the release plan
- [GitHub Actions](https://github.com/features/actions) with a `debian:13` container
- [librsvg](https://wiki.gnome.org/Projects/LibRsvg) to render the artwork during the build

## Project Structure

```
packages/    one folder per source package, each with its own debian/changelog and version
scripts/     build.sh (all packages into out/), versions.sh, plan.sh and ci.sh for the pipeline
docs/        TODO and PROGRESS
```

## Getting Started

The build needs Debian 13. On Windows, use WSL2 with a Debian distribution.

1. Install the tools in Debian:

   `apt-get install -y build-essential debhelper dpkg-dev rsync librsvg2-bin fonts-dejavu-core`

2. Build all packages as root:

   `sh scripts/build.sh`

3. Find the `.deb` files in `out/`.

To release a change, raise the version in `packages/<name>/debian/changelog` of every package you changed and merge into `main`. The pipeline does the rest; without a raised version nothing is released.

## Usage

On an installed Nexonix system the packages arrive with `apt update && apt upgrade`. To try a build in a running VM, copy the `.deb` files from `out/` into it and run `apt install ./nexonix-*.deb`.

## License & Community Guidelines

- [License](LICENSE) — project license.
- [Code of Conduct](CODE_OF_CONDUCT.md) — expected behavior for contributors.
- [Contributing Guide](CONTRIBUTING.md) — how to help the project.
- [Security Policy](SECURITY.md) — reporting security issues.
