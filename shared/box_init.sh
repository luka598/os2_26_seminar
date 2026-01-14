#!/bin/bash
set -xe

apt-get update
apt-get install -y glusterfs-server sshpass vim
systemctl enable glusterd
systemctl start glusterd

echo "192.168.56.101 node1" >> /etc/hosts
echo "192.168.56.102 node2" >> /etc/hosts
echo "192.168.56.103 node3" >> /etc/hosts