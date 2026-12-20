# TODO

## ci: first release

- [ ] ci: push `dev` and `main`, run the workflow, and check the release
  - Do: push, merge `dev` into `main`, wait for the release `v<date>.<run>` with four `.deb` files and `versions.txt`. Push again without raising a version: the run must say `release=false`. Change a file in a package without raising its version: the run must fail.
  - Done when: all three cases behave as described.
  - Check: `gh release list`, the Actions log.

- [ ] chore: add `nexonix-linux/Nexonix_Core` to `Nexonix_Docs/apps.txt` and run its Pages workflow
  - Done when: `apt policy nexonix-branding` shows the version in a VM.

## chore: check the update path

- [ ] chore: raise the version of one package and upgrade an installed system
  - Do: install from an ISO built before the move, raise the version of `nexonix-desktop`, wait for the release and Pages, run `apt upgrade`; check that only that package is offered, `dpkg --audit` is clean. Repeat with `nexonix-branding` (diversions, postinst needs `update-grub` and `update-initramfs` for GRUB and Plymouth changes).
  - Done when: both upgrades finish without errors.

## feat: Nexonix Photos in the system

- [ ] feat: depend on `nexonix-photos` and make it the default image app
  - Do: add `nexonix-photos` to the `Depends` of `nexonix-desktop`; in `nexonix-desktop-settings` ship `/etc/xdg/gnome-mimeapps.list` mapping `image/jpeg`, `image/png`, `image/gif`, `image/webp`, `image/bmp`, `image/tiff`, `image/avif`, `image/heic`, `image/heif` and `image/svg+xml` to `com.nexonix.Photos.desktop` (verify in the VM that it wins over Loupe; if not, try `/usr/share/applications/gnome-mimeapps.list`). Check that the `MimeType` of the Photos desktop entry lists these types. Raise the versions. Loupe stays.
  - Done when: in the VM `xdg-mime query default image/jpeg` prints `com.nexonix.Photos.desktop` and a double click in Files opens Photos.
