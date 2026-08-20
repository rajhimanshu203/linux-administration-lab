# Filesystems and LVM

Typical LVM layout:
```text
Physical Disk → PV → VG → LV → Filesystem
```

Useful commands:
```bash
lsblk
df -hT
df -i
findmnt
pvs
vgs
lvs
```

For storage issues also review:
```bash
dmesg -T | tail -n 50
```

Check both capacity and inode usage before assuming a filesystem is full.
