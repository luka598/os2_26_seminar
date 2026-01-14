#!/bin/bash

set -xe

gluster peer status
gluster volume status gv0
gluster volume info gv0

gluster volume heal gv0 info
gluster volume heal gv0 info summary

gluster volume heal gv0 info split-brain