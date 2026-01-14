#!/bin/bash
set -xe

mount /dev/disk/by-id/ata-VBOX_HARDDISK_VAGRANT /external_storage
mkdir -p /external_storage/gluster