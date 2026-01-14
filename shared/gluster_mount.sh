#!/bin/bash
set -xe

mkdir -p /mnt/gv0
mount -t glusterfs localhost:/gv0 /mnt/gv0
chown -R vagrant:vagrant /mnt/gv0