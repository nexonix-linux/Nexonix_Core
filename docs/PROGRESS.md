# Progress notes

Facts for later sessions that the code does not show.

- The packages were moved here from `Nexonix_Linux/packages/` without history; older notes about them are in `../../Nexonix_Linux/docs/PROGRESS.md` (diversions of `/etc/issue`, GRUB, `.face`, GDM dconf).
- The release workflow and `scripts/plan.sh` have not run on GitHub. `scripts/build.sh` was run in WSL Debian 13 and gave the four `.deb` files.
- Not checked: an `apt upgrade` of a changed package on an installed system (diversions and conffiles can fail on upgrade; look at `dpkg --audit`).
