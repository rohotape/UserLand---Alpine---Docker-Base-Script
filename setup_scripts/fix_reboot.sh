#!/usr/bin/env bash

echo "//////////////////////////////////////////////////////////"
echo "/////               START restart FIX                 /////"
. "/home/userland/setup_scripts/cgroup_fix.sh"
sudo rc-service docker restart

echo "/////               STOP restart FIX                 /////"
