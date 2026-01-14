#!/bin/bash
set -xe

gluster peer probe node2
gluster peer probe node3

gluster volume create gv0 replica 3 \
node1:/external_storage/gluster \
node2:/external_storage/gluster \
node3:/external_storage/gluster

gluster volume start gv0