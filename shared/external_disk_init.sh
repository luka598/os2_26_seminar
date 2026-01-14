#!/bin/bash
set -xe

mkfs.ext4 -F /dev/disk/by-id/ata-VBOX_HARDDISK_VAGRANT
mkdir -p /external_storage