# Nexonix Core

The system packages of Nexonix Linux, built and released apart from the ISO so installed systems get updates through `apt`. Plan: docs/TODO.md, discoveries: docs/PROGRESS.md. Project-wide context: ../PRODUCT.md, ../ROADMAP.md and ../RELEASING.md (versions, releases, the website).

## Packages (`packages/`)
- `nexonix-branding`: os-release, issue, GRUB, Plymouth, wallpaper, login logo, Calamares-visible names.
- `nexonix-desktop`: builds two packages, the metapackage `nexonix-desktop` and `nexonix-desktop-settings` (gschema override, favourites, window buttons, default apps).
- `nexonix-archive-keyring`: key and source file of the Nexonix APT repository.
- `nexonix-installer-config` is live-only and stays in `../Nexonix_Linux`.

## Commands
- Build all packages (Debian in WSL2, as root): `wsl -d Debian --user root -- sh scripts/build.sh`; the `.deb` files land in `out/`.
- Versions of all packages: `sh scripts/versions.sh`.
- Check scripts: `shellcheck scripts/*.sh`.

## Versions and releases
- Every package has its own version in `packages/<name>/debian/changelog`. Raise it by hand, in the same change, whenever anything in that package changes. A change without a raised version is not released, and the pipeline fails on it.
- A push to `main` runs `.github/workflows/release.yml`: when the version list differs from `versions.txt` of the last GitHub Release, it builds all packages and publishes one release holding every `.deb`. Unchanged packages keep their version, so `apt` offers updates only for what changed. `Nexonix_Docs` takes the `.deb` files from the latest release only, which is why the release always holds all of them.

## Conventions
- `main` is merged only by the user, or when the user asks. Work happens on `type/description` branches cut from `dev` and merged back into `dev`.
- The only developer machine is Windows; packages build in WSL2. Anything not run on a real installed system is recorded as unverified in docs/PROGRESS.md.
- Do not use Debian's name or logo as Nexonix branding.
- Code, scripts and docs in English. Default: no comments.
