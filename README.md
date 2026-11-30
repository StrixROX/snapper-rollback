# snapper-rollback
Shell script to enable rollbacks for snapper snapshots.

When using [snapper](https://wiki.archlinux.org/title/Snapper) with BTRFS and the [suggested subvolume layout](https://wiki.archlinux.org/title/Snapper#Suggested_filesystem_layout), you still need an external bootable media to rollback your root subvolume (`@`).

In some cases, I would like to have the ability to manually do `snapper rollback`. Unfortunately, these don't work either because even when doing `sudo snapper -c root --ambit classic rollback`, snapper creates the pre and post snapshots but is unable to replace the active mountpoints in the fstab and kernel configurations which still point to the original `@` even though they should point to the new post snapshot.

Despite this, `snapper undochange` seems to work great for rolling back active subvolumes, including non-root subvolumes such as `@home`. Thus, I decided to create a little script to do this.

# Install

## Manual

1. Copy `snapper-rollback` to `/usr/local/bin`.
2. Ensure execute permissions: `chmod +x /usr/local/bin/snapper-rollback`.

## GNU Make

```bash
make install
make uninstall
```

# Usage

```
Usage: ./snapper-rollback [options] config snapshot_id

Options:
  -h            Show this help text

config          Name of the snapper config
snapshot_id     ID of the snapshot that you want to rollback to
```
